import Foundation

public final class DataManager: @unchecked Sendable {
    public static let shared = DataManager()
    
    private let fileManager = FileManager.default
    private let directoryOverride: URL?
    
    private var baseDirectory: URL {
        if let directoryOverride {
            try? fileManager.createDirectory(at: directoryOverride, withIntermediateDirectories: true)
            return directoryOverride
        }
        let urls = fileManager.urls(for: .applicationSupportDirectory, in: .userDomainMask)
        let appSupport = urls[0].appendingPathComponent("GymTracker", isDirectory: true)
        if !fileManager.fileExists(atPath: appSupport.path) {
            try? fileManager.createDirectory(at: appSupport, withIntermediateDirectories: true)
        }
        return appSupport
    }
    
    private var exercisesFileURL: URL {
        baseDirectory.appendingPathComponent("exercises.json")
    }
    
    private var workoutsFileURL: URL {
        baseDirectory.appendingPathComponent("workouts.json")
    }
    
    private var activeWorkoutFileURL: URL {
        baseDirectory.appendingPathComponent("active_workout.json")
    }
    
    private var templatesFileURL: URL {
        baseDirectory.appendingPathComponent("templates.json")
    }
    
    private var settingsFileURL: URL {
        baseDirectory.appendingPathComponent("settings.json")
    }
    
    private let encoder: JSONEncoder = {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601
        return encoder
    }()
    
    private let decoder: JSONDecoder = {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }()
    
    init(directory: URL? = nil) { directoryOverride = directory }

    private struct ImportSnapshot: Codable {
        let exercises: [Exercise]
        let workouts: [Workout]
        let activeWorkout: Workout?
    }

    private var pendingImportURL: URL { baseDirectory.appendingPathComponent("pending-import.json") }

    private func pendingImport() -> ImportSnapshot? {
        guard let data = try? Data(contentsOf: pendingImportURL) else { return nil }
        return try? decoder.decode(ImportSnapshot.self, from: data)
    }

    // The atomically written snapshot is the commit point. Readers use it until all
    // legacy files are flushed, including after a process exit or interrupted write.
    private func finishPendingImport() throws {
        guard fileManager.fileExists(atPath: pendingImportURL.path) else { return }
        let snapshot = try decoder.decode(ImportSnapshot.self, from: Data(contentsOf: pendingImportURL))
        try encoder.encode(snapshot.exercises).write(to: exercisesFileURL, options: .atomic)
        try encoder.encode(snapshot.workouts).write(to: workoutsFileURL, options: .atomic)
        if let active = snapshot.activeWorkout {
            try encoder.encode(active).write(to: activeWorkoutFileURL, options: .atomic)
        } else if fileManager.fileExists(atPath: activeWorkoutFileURL.path) {
            try fileManager.removeItem(at: activeWorkoutFileURL)
        }
        try fileManager.removeItem(at: pendingImportURL)
    }

    func saveImportedData(_ result: WorkoutImportResult, activeWorkout: Workout?, source: Data) throws {
        try finishPendingImport()
        let backupDirectory = baseDirectory.appendingPathComponent("ImportBackups/\(UUID().uuidString)", isDirectory: true)
        try fileManager.createDirectory(at: backupDirectory, withIntermediateDirectories: true)
        for filename in ["exercises.json", "workouts.json", "active_workout.json", "templates.json", "settings.json"] {
            let original = baseDirectory.appendingPathComponent(filename)
            if fileManager.fileExists(atPath: original.path) {
                try fileManager.copyItem(at: original, to: backupDirectory.appendingPathComponent(filename))
            }
        }
        try source.write(to: backupDirectory.appendingPathComponent("import-source.json"), options: .atomic)
        let snapshot = ImportSnapshot(exercises: result.exercises, workouts: result.workouts, activeWorkout: activeWorkout)
        try encoder.encode(snapshot).write(to: pendingImportURL, options: .atomic)
        // Once committed, a failed flush is recoverable from the snapshot.
        try? finishPendingImport()
    }

    
    // MARK: - Exercises
    public func loadExercises() -> [Exercise] {
        if let pending = pendingImport() { return pending.exercises }
        if let data = try? Data(contentsOf: exercisesFileURL),
           let list = try? decoder.decode([Exercise].self, from: data), !list.isEmpty {
            return list
        }
        let initial = SeedData.initialExercises
        saveExercises(initial)
        return initial
    }
    
    public func saveExercises(_ exercises: [Exercise]) {
        do {
            try finishPendingImport()
            let data = try encoder.encode(exercises)
            try data.write(to: exercisesFileURL, options: .atomic)
        } catch {
            print("Failed to save exercises: \(error)")
        }
    }
    
    // MARK: - Workouts (History)
    public func loadWorkouts() -> [Workout] {
        if let pending = pendingImport() { return pending.workouts.sorted { $0.date > $1.date } }
        guard let data = try? Data(contentsOf: workoutsFileURL),
              let list = try? decoder.decode([Workout].self, from: data) else {
            return []
        }
        return list.sorted { $0.date > $1.date }
    }
    
    public func saveWorkouts(_ workouts: [Workout]) {
        do {
            try finishPendingImport()
            let data = try encoder.encode(workouts)
            try data.write(to: workoutsFileURL, options: .atomic)
        } catch {
            print("Failed to save workouts: \(error)")
        }
    }
    
    // MARK: - Active Workout (In-Progress)
    public func loadActiveWorkout() -> Workout? {
        if let pending = pendingImport() { return pending.activeWorkout }
        guard fileManager.fileExists(atPath: activeWorkoutFileURL.path),
              let data = try? Data(contentsOf: activeWorkoutFileURL),
              let workout = try? decoder.decode(Workout.self, from: data) else {
            return nil
        }
        return workout
    }
    
    public func saveActiveWorkout(_ workout: Workout?) {
        guard let workout = workout else {
            clearActiveWorkout()
            return
        }
        do {
            try finishPendingImport()
            let data = try encoder.encode(workout)
            try data.write(to: activeWorkoutFileURL, options: .atomic)
        } catch {
            print("Failed to save active workout: \(error)")
        }
    }
    
    public func clearActiveWorkout() {
        do {
            try finishPendingImport()
            if fileManager.fileExists(atPath: activeWorkoutFileURL.path) {
                try fileManager.removeItem(at: activeWorkoutFileURL)
            }
        } catch { print("Failed to clear active workout: \(error)") }
    }
    
    // MARK: - Templates
    public func loadTemplates(exercises: [Exercise]) -> [WorkoutTemplate] {
        if let data = try? Data(contentsOf: templatesFileURL),
           let list = try? decoder.decode([WorkoutTemplate].self, from: data), !list.isEmpty {
            return list
        }
        let initial = SeedData.defaultTemplates(for: exercises)
        saveTemplates(initial)
        return initial
    }
    
    public func saveTemplates(_ templates: [WorkoutTemplate]) {
        do {
            try finishPendingImport()
            let data = try encoder.encode(templates)
            try data.write(to: templatesFileURL, options: .atomic)
        } catch {
            print("Failed to save templates: \(error)")
        }
    }
    
    // MARK: - Settings
    public func loadSettings() -> UserSettings {
        if let data = try? Data(contentsOf: settingsFileURL),
           let settings = try? decoder.decode(UserSettings.self, from: data) {
            return settings
        }
        let initial = UserSettings()
        saveSettings(initial)
        return initial
    }
    
    public func saveSettings(_ settings: UserSettings) {
        do {
            try finishPendingImport()
            let data = try encoder.encode(settings)
            try data.write(to: settingsFileURL, options: .atomic)
        } catch {
            print("Failed to save settings: \(error)")
        }
    }
    
    // MARK: - Export Data (Local Only)
    public func exportDataAsJSON(workouts: [Workout], exercises: [Exercise]) -> URL? {
        struct ExportPayload: Codable {
            let exportDate: Date
            let appVersion: String
            let workoutsCount: Int
            let exercisesCount: Int
            let workouts: [Workout]
            let exercises: [Exercise]
        }
        
        let payload = ExportPayload(
            exportDate: Date(),
            appVersion: "1.0",
            workoutsCount: workouts.count,
            exercisesCount: exercises.count,
            workouts: workouts,
            exercises: exercises
        )
        
        guard let data = try? encoder.encode(payload) else { return nil }
        
        let tempDir = fileManager.temporaryDirectory
        let fileURL = tempDir.appendingPathComponent("GymTracker_Export_\(Int(Date().timeIntervalSince1970)).json")
        do {
            try data.write(to: fileURL, options: .atomic)
            return fileURL
        } catch {
            print("Failed to export JSON: \(error)")
            return nil
        }
    }
}

struct WorkoutImportPayload: Codable {
    let workouts: [Workout]
    let exercises: [Exercise]
}

struct WorkoutImportResult {
    let workouts: [Workout]
    let exercises: [Exercise]
    let addedWorkouts: Int
    let addedExercises: Int
    let retainedWorkouts: Int
}

enum WorkoutImportError: LocalizedError {
    case invalid(String)
    var errorDescription: String? {
        switch self {
        case .invalid(let reason): return "Não foi possível importar: \(reason)"
        }
    }
}

enum WorkoutImporter {
    static func decode(_ data: Data) throws -> WorkoutImportPayload {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        let payload: WorkoutImportPayload
        do { payload = try decoder.decode(WorkoutImportPayload.self, from: data) }
        catch { throw WorkoutImportError.invalid("o ficheiro não é uma exportação GymTracker válida.") }
        guard Set(payload.workouts.map(\.id)).count == payload.workouts.count,
              Set(payload.exercises.map(\.id)).count == payload.exercises.count else {
            throw WorkoutImportError.invalid("existem identificadores repetidos no ficheiro.")
        }
        for workout in payload.workouts {
            guard Set(workout.exercises.map(\.id)).count == workout.exercises.count else {
                throw WorkoutImportError.invalid("um treino contém exercícios com identificadores repetidos.")
            }
            for exercise in workout.exercises {
                guard Set(exercise.sets.map(\.id)).count == exercise.sets.count,
                      exercise.sets.allSatisfy({ $0.weight.isFinite && $0.weight >= 0 && $0.reps >= 0 }) else {
                    throw WorkoutImportError.invalid("um exercício contém séries inválidas.")
                }
            }
        }
        return payload
    }

    static func merge(_ payload: WorkoutImportPayload, exercises: [Exercise], workouts: [Workout]) throws -> WorkoutImportResult {
        var mergedExercises = exercises
        var mapping: [UUID: UUID] = [:]
        func key(_ name: String) -> String {
            name.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        }
        func resolve(_ incoming: Exercise) throws -> UUID {
            if let mapped = mapping[incoming.id] { return mapped }
            if let existing = mergedExercises.first(where: { $0.id == incoming.id }) {
                guard key(existing.name) == key(incoming.name), existing.muscleGroup == incoming.muscleGroup else {
                    throw WorkoutImportError.invalid("o mesmo identificador pertence a exercícios diferentes. Os dados atuais não foram alterados.")
                }
                mapping[incoming.id] = existing.id
                return existing.id
            }
            // New installs seed different UUIDs. Reuse the local catalogue so charts
            // and templates point to the imported history instead of duplicate entries.
            if let index = mergedExercises.firstIndex(where: {
                key($0.name) == key(incoming.name) && $0.muscleGroup == incoming.muscleGroup
            }) {
                if mergedExercises[index].notes == nil { mergedExercises[index].notes = incoming.notes }
                mapping[incoming.id] = mergedExercises[index].id
                return mergedExercises[index].id
            }
            mergedExercises.append(incoming)
            mapping[incoming.id] = incoming.id
            return incoming.id
        }
        for exercise in payload.exercises { _ = try resolve(exercise) }
        var mergedWorkouts = workouts
        var known = Set(workouts.map(\.id))
        var retained = 0
        for var workout in payload.workouts {
            // Never overwrite a local workout, including a locally edited copy.
            guard known.insert(workout.id).inserted else { retained += 1; continue }
            for index in workout.exercises.indices {
                let old = workout.exercises[index]
                let reference = Exercise(id: old.exerciseId, name: old.exerciseName,
                                         muscleGroup: old.muscleGroup, isCustom: true)
                workout.exercises[index].exerciseId = try resolve(reference)
            }
            mergedWorkouts.append(workout)
        }
        mergedWorkouts.sort { $0.date > $1.date }
        return WorkoutImportResult(workouts: mergedWorkouts, exercises: mergedExercises,
                                   addedWorkouts: mergedWorkouts.count - workouts.count,
                                   addedExercises: mergedExercises.count - exercises.count,
                                   retainedWorkouts: retained)
    }
}
