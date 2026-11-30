import Foundation

@main
struct WorkoutImportTests {
    static func main() throws {
        let squat = Exercise(name: "Barbell Squat", muscleGroup: .quads)
        let oldSquat = Exercise(name: "Barbell Squat", muscleGroup: .quads)
        let orphanID = UUID()
        let set = WorkoutSet(setNumber: 1, weight: 42.5, reps: 8, isCompleted: false)
        let old = Workout(name: "Legs", exercises: [
            WorkoutExercise(exerciseId: oldSquat.id, exerciseName: oldSquat.name,
                            muscleGroup: .quads, sets: [set], notes: "Keep this note"),
            WorkoutExercise(exerciseId: orphanID, exerciseName: "Custom exercise",
                            muscleGroup: .other, sets: [set])
        ])
        let current = Workout(name: "Current session")
        let payload = WorkoutImportPayload(workouts: [old], exercises: [oldSquat])
        let merged = try WorkoutImporter.merge(payload, exercises: [squat], workouts: [current])
        assert(merged.addedWorkouts == 1 && merged.addedExercises == 1)
        let imported = merged.workouts.first { $0.id == old.id }!
        assert(imported.exercises[0].exerciseId == squat.id)
        assert(imported.exercises[0].sets == old.exercises[0].sets)
        assert(imported.exercises[0].notes == "Keep this note")
        assert(merged.exercises.contains { $0.id == orphanID })
        let repeated = try WorkoutImporter.merge(payload, exercises: merged.exercises, workouts: merged.workouts)
        assert(repeated.addedWorkouts == 0 && repeated.addedExercises == 0)
        assert(repeated.retainedWorkouts == 1)
        var edited = old
        edited.name = "Locally edited"
        let kept = try WorkoutImporter.merge(payload, exercises: [squat], workouts: [edited])
        assert(kept.workouts[0].name == "Locally edited")
        let collision = Exercise(id: squat.id, name: "Unrelated exercise", muscleGroup: .back)
        do {
            _ = try WorkoutImporter.merge(.init(workouts: [], exercises: [collision]), exercises: [squat], workouts: [])
            fatalError("Conflicting exercise ID accepted")
        } catch is WorkoutImportError {}
        do {
            _ = try WorkoutImporter.decode(Data("{}".utf8))
            fatalError("Malformed export accepted")
        } catch is WorkoutImportError {}
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        let source = try encoder.encode(payload)
        _ = try WorkoutImporter.decode(source)
        let duplicate = WorkoutImportPayload(workouts: [old, old], exercises: [oldSquat])
        do {
            _ = try WorkoutImporter.decode(encoder.encode(duplicate))
            fatalError("Duplicate workout IDs accepted")
        } catch is WorkoutImportError {}

        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: directory) }
        let storage = DataManager(directory: directory)
        storage.saveExercises([squat])
        storage.saveWorkouts([current])
        storage.saveActiveWorkout(current)
        try storage.saveImportedData(merged, activeWorkout: current, source: source)
        let reopened = DataManager(directory: directory)
        assert(reopened.loadWorkouts().count == 2)
        assert(reopened.loadExercises().count == 2)
        assert(reopened.loadActiveWorkout()?.id == current.id)
        let backups = try FileManager.default.contentsOfDirectory(at: directory.appendingPathComponent("ImportBackups"), includingPropertiesForKeys: nil)
        assert(backups.count == 1)
        let backedUpSource = try Data(contentsOf: backups[0].appendingPathComponent("import-source.json"))
        assert(backedUpSource == source)

        // Simulate interruption between writing the exercise catalogue and workouts.
        let interruptedDirectory = directory.appendingPathComponent("interrupted")
        try FileManager.default.createDirectory(at: interruptedDirectory.appendingPathComponent("workouts.json"), withIntermediateDirectories: true)
        let interrupted = DataManager(directory: interruptedDirectory)
        try interrupted.saveImportedData(merged, activeWorkout: current, source: source)
        assert(FileManager.default.fileExists(atPath: interruptedDirectory.appendingPathComponent("pending-import.json").path))
        let recovered = DataManager(directory: interruptedDirectory)
        assert(recovered.loadWorkouts().count == 2)
        assert(recovered.loadExercises().count == 2)
        assert(recovered.loadActiveWorkout()?.id == current.id)
        try FileManager.default.removeItem(at: interruptedDirectory.appendingPathComponent("workouts.json"))
        recovered.saveWorkouts(merged.workouts)
        assert(!FileManager.default.fileExists(atPath: interruptedDirectory.appendingPathComponent("pending-import.json").path))
        assert(DataManager(directory: interruptedDirectory).loadWorkouts().count == 2)

        // Optional real export stays local and never becomes a repository fixture.
        if CommandLine.arguments.count > 1 {
            let data = try Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[1]))
            let real = try WorkoutImporter.decode(data)
            let result = try WorkoutImporter.merge(real, exercises: SeedData.initialExercises, workouts: [])
            assert(result.addedWorkouts == real.workouts.count)
            for original in real.workouts {
                let restored = result.workouts.first { $0.id == original.id }!
                assert(restored.date == original.date && restored.notes == original.notes)
                assert(restored.exercises.count == original.exercises.count)
                for (before, after) in zip(original.exercises, restored.exercises) {
                    assert(before.sets == after.sets && before.notes == after.notes)
                    assert(result.exercises.contains { $0.id == after.exerciseId })
                }
            }
            let again = try WorkoutImporter.merge(real, exercises: result.exercises, workouts: result.workouts)
            assert(again.addedWorkouts == 0 && again.addedExercises == 0)
            print("Real export verified: \(real.workouts.count) workouts, \(real.exercises.count) exercises; sets and notes preserved; repeat import adds no duplicates.")
        }
        print("Import, merge, backup and interrupted-write recovery checks passed.")
    }
}
