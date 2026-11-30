import Foundation

public struct SeedData {
    public static let initialExercises: [Exercise] = [
        // MARK: - CHEST
        Exercise(name: "Barbell Bench Press", muscleGroup: .chest),
        Exercise(name: "Dumbbell Bench Press", muscleGroup: .chest),
        Exercise(name: "Incline Barbell Bench Press", muscleGroup: .chest),
        Exercise(name: "Incline Dumbbell Press", muscleGroup: .chest),
        Exercise(name: "Decline Bench Press", muscleGroup: .chest),
        Exercise(name: "Dumbbell Fly", muscleGroup: .chest),
        Exercise(name: "Cable Chest Fly", muscleGroup: .chest),
        Exercise(name: "Pec Deck", muscleGroup: .chest),
        Exercise(name: "Machine Chest Press", muscleGroup: .chest),
        Exercise(name: "Push-Up", muscleGroup: .chest),
        Exercise(name: "Chest Press", muscleGroup: .chest),
        Exercise(name: "Smith Machine Bench Press", muscleGroup: .chest),

        // MARK: - SHOULDERS
        Exercise(name: "Barbell Overhead Press", muscleGroup: .shoulders),
        Exercise(name: "Dumbbell Shoulder Press", muscleGroup: .shoulders),
        Exercise(name: "Arnold Press", muscleGroup: .shoulders),
        Exercise(name: "Machine Shoulder Press", muscleGroup: .shoulders),
        Exercise(name: "Dumbbell Lateral Raise", muscleGroup: .shoulders),
        Exercise(name: "Cable Lateral Raise", muscleGroup: .shoulders),
        Exercise(name: "Front Raise", muscleGroup: .shoulders),
        Exercise(name: "Rear Delt Fly", muscleGroup: .shoulders),
        Exercise(name: "Reverse Pec Deck", muscleGroup: .shoulders),
        Exercise(name: "Face Pull", muscleGroup: .shoulders),
        Exercise(name: "Upright Row", muscleGroup: .shoulders),

        // MARK: - BACK
        Exercise(name: "Pull-Up", muscleGroup: .back),
        Exercise(name: "Chin-Up", muscleGroup: .back),
        Exercise(name: "Lat Pulldown", muscleGroup: .back),
        Exercise(name: "Close-Grip Lat Pulldown", muscleGroup: .back),
        Exercise(name: "Seated Cable Row", muscleGroup: .back),
        Exercise(name: "Barbell Row", muscleGroup: .back),
        Exercise(name: "Dumbbell Row", muscleGroup: .back),
        Exercise(name: "Chest-Supported Row", muscleGroup: .back),
        Exercise(name: "T-Bar Row", muscleGroup: .back),
        Exercise(name: "Machine Row", muscleGroup: .back),
        Exercise(name: "Straight-Arm Pulldown", muscleGroup: .back),
        Exercise(name: "Single-Arm Cable Row", muscleGroup: .back),
        Exercise(name: "Deadlift", muscleGroup: .back),
        Exercise(name: "Romanian Deadlift", muscleGroup: .back),

        // MARK: - BICEPS
        Exercise(name: "Barbell Curl", muscleGroup: .biceps),
        Exercise(name: "EZ-Bar Curl", muscleGroup: .biceps),
        Exercise(name: "Dumbbell Curl", muscleGroup: .biceps),
        Exercise(name: "Hammer Curl", muscleGroup: .biceps),
        Exercise(name: "Incline Dumbbell Curl", muscleGroup: .biceps),
        Exercise(name: "Preacher Curl", muscleGroup: .biceps),
        Exercise(name: "Cable Curl", muscleGroup: .biceps),
        Exercise(name: "Concentration Curl", muscleGroup: .biceps),
        Exercise(name: "Machine Curl", muscleGroup: .biceps),
        Exercise(name: "Bayesian Curl", muscleGroup: .biceps),

        // MARK: - TRICEPS
        Exercise(name: "Triceps Pushdown", muscleGroup: .triceps),
        Exercise(name: "Rope Pushdown", muscleGroup: .triceps),
        Exercise(name: "Bar Pushdown", muscleGroup: .triceps),
        Exercise(name: "Overhead Triceps Extension", muscleGroup: .triceps),
        Exercise(name: "Dumbbell Overhead Extension", muscleGroup: .triceps),
        Exercise(name: "Skull Crushers", muscleGroup: .triceps),
        Exercise(name: "Close-Grip Bench Press", muscleGroup: .triceps),
        Exercise(name: "Cable Overhead Extension", muscleGroup: .triceps),
        Exercise(name: "Triceps Dip", muscleGroup: .triceps),
        Exercise(name: "Assisted Dip", muscleGroup: .triceps),

        // MARK: - LEGS — QUADRICEPS
        Exercise(name: "Barbell Squat", muscleGroup: .quads),
        Exercise(name: "Front Squat", muscleGroup: .quads),
        Exercise(name: "Hack Squat", muscleGroup: .quads),
        Exercise(name: "Leg Press", muscleGroup: .quads),
        Exercise(name: "Bulgarian Split Squat", muscleGroup: .quads),
        Exercise(name: "Walking Lunges", muscleGroup: .quads),
        Exercise(name: "Dumbbell Lunges", muscleGroup: .quads),
        Exercise(name: "Leg Extension", muscleGroup: .quads),
        Exercise(name: "Goblet Squat", muscleGroup: .quads),
        Exercise(name: "Smith Machine Squat", muscleGroup: .quads),

        // MARK: - HAMSTRINGS / GLUTES
        Exercise(name: "Stiff-Leg Deadlift", muscleGroup: .hamstringsGlutes),
        Exercise(name: "Leg Curl", muscleGroup: .hamstringsGlutes),
        Exercise(name: "Seated Leg Curl", muscleGroup: .hamstringsGlutes),
        Exercise(name: "Lying Leg Curl", muscleGroup: .hamstringsGlutes),
        Exercise(name: "Hip Thrust", muscleGroup: .hamstringsGlutes),
        Exercise(name: "Glute Bridge", muscleGroup: .hamstringsGlutes),
        Exercise(name: "Good Morning", muscleGroup: .hamstringsGlutes),
        Exercise(name: "Cable Kickback", muscleGroup: .hamstringsGlutes),

        // MARK: - CALVES
        Exercise(name: "Standing Calf Raise", muscleGroup: .calves),
        Exercise(name: "Seated Calf Raise", muscleGroup: .calves),
        Exercise(name: "Leg Press Calf Raise", muscleGroup: .calves),
        Exercise(name: "Donkey Calf Raise", muscleGroup: .calves),

        // MARK: - ABS / CORE
        Exercise(name: "Cable Crunch", muscleGroup: .absCore),
        Exercise(name: "Hanging Leg Raise", muscleGroup: .absCore),
        Exercise(name: "Knee Raise", muscleGroup: .absCore),
        Exercise(name: "Ab Wheel", muscleGroup: .absCore),
        Exercise(name: "Plank", muscleGroup: .absCore),
        Exercise(name: "Side Plank", muscleGroup: .absCore),
        Exercise(name: "Machine Crunch", muscleGroup: .absCore),
        Exercise(name: "Russian Twist", muscleGroup: .absCore),
        Exercise(name: "Decline Sit-Up", muscleGroup: .absCore),

        // MARK: - OTHER / FULL BODY
        Exercise(name: "Farmer's Walk", muscleGroup: .other),
        Exercise(name: "Kettlebell Swing", muscleGroup: .other),
        Exercise(name: "Clean", muscleGroup: .other),
        Exercise(name: "Power Clean", muscleGroup: .other),
        Exercise(name: "Snatch", muscleGroup: .other),
        Exercise(name: "Sled Push", muscleGroup: .other)
    ]
    
    public static func defaultTemplates(for exercises: [Exercise]) -> [WorkoutTemplate] {
        func ids(for names: [String]) -> [UUID] {
            names.compactMap { name in
                exercises.first(where: { $0.name.lowercased() == name.lowercased() })?.id
            }
        }
        
        return [
            WorkoutTemplate(
                name: "Push",
                notes: "Chest, Shoulders & Triceps focus",
                exerciseIds: ids(for: [
                    "Dumbbell Bench Press",
                    "Incline Dumbbell Press",
                    "Cable Chest Fly",
                    "Arnold Press",
                    "Dumbbell Lateral Raise",
                    "Triceps Pushdown"
                ])
            ),
            WorkoutTemplate(
                name: "Pull",
                notes: "Back, Rear Delts & Biceps focus",
                exerciseIds: ids(for: [
                    "Pull-Up",
                    "Lat Pulldown",
                    "Barbell Row",
                    "Face Pull",
                    "Barbell Curl",
                    "Hammer Curl"
                ])
            ),
            WorkoutTemplate(
                name: "Legs",
                notes: "Quads, Hamstrings & Calves focus",
                exerciseIds: ids(for: [
                    "Barbell Squat",
                    "Romanian Deadlift",
                    "Leg Press",
                    "Leg Curl",
                    "Standing Calf Raise"
                ])
            ),
            WorkoutTemplate(
                name: "Upper",
                notes: "Complete upper body routine",
                exerciseIds: ids(for: [
                    "Barbell Bench Press",
                    "Barbell Row",
                    "Barbell Overhead Press",
                    "Lat Pulldown",
                    "Dumbbell Curl",
                    "Skull Crushers"
                ])
            ),
            WorkoutTemplate(
                name: "Lower",
                notes: "Complete lower body routine",
                exerciseIds: ids(for: [
                    "Barbell Squat",
                    "Romanian Deadlift",
                    "Bulgarian Split Squat",
                    "Leg Extension",
                    "Seated Calf Raise"
                ])
            ),
            WorkoutTemplate(
                name: "Full Body",
                notes: "Compound movements for the entire body",
                exerciseIds: ids(for: [
                    "Barbell Squat",
                    "Barbell Bench Press",
                    "Pull-Up",
                    "Dumbbell Shoulder Press",
                    "Romanian Deadlift"
                ])
            )
        ]
    }
}

// A suggested gym base, kept separate from the user's saved templates and history.
struct HandballSession: Identifiable {
    let id: String
    let name: String
    let focus: String
    let movements: [HandballMovement]
}

struct HandballMovement: Identifiable {
    var id: String { name }
    let name: String
    let group: MuscleGroup
    let sets: Int
    let guidance: String
}

enum HandballPlan {
    static let introduction = "4 sessões de 75–90 min: dois dias de inferior e dois de superior, para ganhar músculo e desenvolver força, potência de remate e mudanças de direção. Ponto de partida: 3–4 meses de ginásio regular, experiência anterior de andebol, sem dores atuais e sem treinos da modalidade nesta fase. A experiência anterior ajuda, mas a progressão parte da capacidade atual."
    static let progression = "Bloco inicial de 8 semanas. Semanas 1–2: nos exercícios de força com 3–4 séries, retira uma série; mantém os acessórios de 2 séries. Escolhe cargas com 3 repetições em reserva. Semanas 3–6: volume indicado, geralmente 2 reps em reserva (1–2 nos acessórios). Quando atingires o topo do intervalo em todas as séries com técnica estável, aumenta pelo menor incremento disponível. Semana 7: reduz as séries aproximadamente para metade, arredondando para cima, com 3–4 reps em reserva. Semana 8: retoma o volume que toleravas e compara a evolução, sem testar máximos. Antecipa a semana leve se o rendimento cair em duas sessões seguidas ou a recuperação piorar. Descansa 2–3 min nos compostos e 60–90 s nos acessórios. Dor articular: interrompe o exercício; se persistir, procura avaliação."
    static let athleticProgression = "O bloco atlético vem depois do aquecimento e antes dos pesos, nos quatro dias. Semanas 1–2: 2 séries por exercício atlético; deslocações a cerca de 50–60%, saltos baixos e lançamentos leves. Semanas 3–6: passa às séries indicadas e aumenta gradualmente a intenção de velocidade, apenas mantendo controlo e sem dor no treino ou no dia seguinte. Não aumentes simultaneamente volume, velocidade e dificuldade. Semana 7: metade das séries, arredondando para cima; semana 8: retoma o nível tolerado. Descansa 60–90 s, até 2 min nos lançamentos. Reinicia cada repetição; termina se a velocidade ou o controlo diminuírem. Sem circuitos até à exaustão e sem sprints máximos no corredor."
    static let gymSpace = "Usa piso aderente e a zona desimpedida. Nos 10 m, marca 3 m para acelerar e mais 3 m para travar, deixando o restante como margem: sem sprints máximos em direção a uma parede. Mudanças diagonais exigem também espaço livre lateral; se o corredor for estreito, faz apenas travagem linear e passo lateral no lugar. Usa marcas planas no chão; o step baixo e estável serve para step-ups, não como obstáculo nas fintas nem para saltos em profundidade."
    static let transfer = "Remate: procura transmitir força dos apoios e anca para tronco e braço; não basta fortalecer o ombro. Nos lançamentos de bola medicinal, usa as duas mãos e treina ambos os lados. Só lança se houver bola adequada e parede/zona autorizada; sem isso, usa a alternativa no cabo, que trabalha força de rotação mas não substitui o lançamento. Para fintas, aprende primeiro travagem e saída planeada; depois acrescenta um sinal imprevisível de um parceiro, se houver espaço. A técnica de remate com bola de andebol e a leitura de um defensor precisam depois de prática no campo."
    static let schedule = "Segunda: Inferior A. Terça: Superior A. Quarta: corrida fácil 20–30 min, a ritmo de conversa, ou descanso. Quinta: Inferior B. Sexta: Superior B. Sábado: segunda corrida fácil opcional, apenas se recuperado. Domingo: descanso. Passadeira é alternativa à rua. Nas primeiras 2 semanas mantém só uma corrida. Não acrescentes já intervalos intensos: primeiro adapta-te aos dois dias de pernas. Ao regressares ao andebol, revê o volume total."
    static let sessionTiming = "75–90 min incluindo transições: 10 min de aquecimento, 12–15 min de potência/técnica, 40–45 min de força e hipertrofia, 10–15 min de acessórios e registo. No aquecimento: cardio leve, mobilidade dinâmica, ensaio dos apoios/ombros e séries de aproximação antes das cargas de trabalho. Se só tiveres 75 min, retira a última série de dois acessórios; preserva os descansos e a qualidade do bloco atlético. As séries de aquecimento não contam para as séries indicadas."
    static let monitoring = "Regista carga, reps e reps em reserva nos exercícios principais. Na semana 1 e na semana 8 compara, com o mesmo aquecimento e condições: carga/reps de squat e bench sem chegar à falha; altura do salto se tiveres uma medição consistente; vídeo de uma travagem e saída para cada lado. Nos lançamentos usa sempre a mesma bola e distância; sem medição de velocidade, avalia a execução e não inventes um ganho de potência. Para mudar de nível, procura aterragem estável e travagem controlada em todas as reps. Não precisas de terminar esgotado para a sessão ter sido produtiva."
    static let mobility = [
        "1 min · Marcha suave no lugar e círculos pequenos dos ombros.",
        "1 min · Cat–cow, devagar e sem forçar a amplitude.",
        "1 min · Rotação torácica deitado de lado, 30 s por lado.",
        "1 min · Transições de anca 90/90, com apoio das mãos.",
        "1 min · Mobilidade do tornozelo, joelho em direção à parede, 30 s por lado.",
        "1 min · Alongamento suave dos flexores da anca, 30 s por lado.",
        "1 min · Deslizar os braços na parede, apenas numa amplitude confortável."
    ]
    static let sessions: [HandballSession] = [
        HandballSession(id: "lower-a", name: "Inferior A · Aceleração e força", focus: "75–90 min · Impulsão, primeiros passos e travagem linear. Depois, força de pernas e tronco.", movements: [
            .init(name: "Countermovement Jump to Stick", group: .other, sets: 3, guidance: "Bloco atlético · 3 saltos verticais sem carga, estabilizando 2 s em cada aterragem. Começa baixo, reinicia cada repetição, descansa 60–90 s. Se ainda não controlares a aterragem, faz Snap Down sem salto. Regista saltos em reps e 0 kg."),
            .init(name: "3 m Acceleration to Controlled Stop", group: .other, sets: 3, guidance: "Bloco atlético · 2 percursos por série. Acelera 3 m a velocidade moderada e trava progressivamente nos 3 m seguintes, com passos curtos e anca baixa. Alterna o último apoio, estabiliza 2 s e regressa a andar. Regista percursos em reps e 0 kg. Descansa 60–90 s entre séries."),
            .init(name: "Barbell Squat", group: .quads, sets: 4, guidance: "5–8 reps, 2 reps em reserva após adaptação. Descansa 2–3 min. Alternativa: Leg Press se a técnica de squat ainda não for consistente."),
            .init(name: "Romanian Deadlift", group: .hamstringsGlutes, sets: 3, guidance: "6–10 reps, 2 reps em reserva; descida controlada, sem perder a posição do tronco."),
            .init(name: "Bulgarian Split Squat", group: .quads, sets: 2, guidance: "8–10 reps por lado. Usa apoio se necessário."),
            .init(name: "Leg Curl", group: .hamstringsGlutes, sets: 2, guidance: "10–15 reps."),
            .init(name: "Standing Calf Raise", group: .calves, sets: 3, guidance: "10–15 reps, amplitude controlada."),
            .init(name: "Pallof Press", group: .absCore, sets: 2, guidance: "10–12 reps por lado. Resiste à rotação, sem rodar o tronco.")
        ]),
        HandballSession(id: "upper-a", name: "Superior A · Potência e força", focus: "75–90 min · Potência de rotação, força de empurrar e puxar, ombros e braços.", movements: [
            .init(name: "Medicine Ball Rotational Scoop Throw", group: .other, sets: 3, guidance: "Bloco atlético · 4 lançamentos por lado, com as duas mãos e bola leve que consigas acelerar (por exemplo 1–2 kg). Roda os pés e a anca com o tronco; não torças sobre um pé preso. Reinicia entre lançamentos e descansa 90–120 s entre séries. Só numa parede/zona autorizada e com bola adequada; deixa cair o ressalto. Sem condições: Cable Rotation 2 × 8 por lado, controlada, sem tentar lançar a pega. Não imites um remate máximo com bola pesada."),
            .init(name: "Dumbbell Bench Press", group: .chest, sets: 4, guidance: "6–8 reps, 2 reps em reserva após adaptação. Descansa 2–3 min."),
            .init(name: "Chest-Supported Row", group: .back, sets: 3, guidance: "8–12 reps."),
            .init(name: "Half-Kneeling Landmine Press", group: .shoulders, sets: 2, guidance: "8–10 reps por lado. Alternativa: press unilateral no cabo, leve e controlado."),
            .init(name: "Lat Pulldown", group: .back, sets: 3, guidance: "8–12 reps. Alternativa: Pull-Up assistido."),
            .init(name: "Dumbbell Lateral Raise", group: .shoulders, sets: 2, guidance: "12–15 reps."),
            .init(name: "Triceps Pushdown", group: .triceps, sets: 2, guidance: "10–15 reps."),
            .init(name: "Cable External Rotation", group: .shoulders, sets: 2, guidance: "12–15 reps por lado, leve e sem dor.")
        ]),
        HandballSession(id: "lower-b", name: "Inferior B · Mudança de direção", focus: "75–90 min · Apoio lateral, saída de finta, força unilateral e cadeia posterior.", movements: [
            .init(name: "Lateral Step to Stick", group: .other, sets: 3, guidance: "Bloco atlético · 3 reps por lado, estabiliza 2 s, joelho alinhado com o pé. Nas semanas 1–2: passo lateral, 2 séries. Depois de controlares sem dor, progride para salto lateral curto, até 3 × 3 por lado. Descansa 60–90 s. Sem step nem altura adicional."),
            .init(name: "Feint to 45-Degree Cut", group: .other, sets: 3, guidance: "Bloco atlético · 2 saídas por lado por série. Aproximação de 2 m, desacelera, finta com o corpo e sai 2 m na diagonal a 45°, reservando espaço para parar. Começa a 50–60%, direção planeada, ambos os lados. Mais tarde, um parceiro pode indicar esquerda/direita antes do apoio. Só com largura livre suficiente; num corredor estreito faz um passo lateral no lugar e regresso ao centro. Regista saídas em reps e 0 kg. Descansa 60–90 s."),
            .init(name: "Step-Up", group: .quads, sets: 3, guidance: "8–10 reps por lado num step baixo e estável; sobe com intenção rápida, sem saltar, e controla a descida. Começa sem carga e evita impulso da perna que está no chão."),
            .init(name: "Hip Thrust", group: .hamstringsGlutes, sets: 3, guidance: "8–12 reps."),
            .init(name: "Leg Curl", group: .hamstringsGlutes, sets: 3, guidance: "10–15 reps."),
            .init(name: "Hip Adduction Machine", group: .quads, sets: 2, guidance: "12–15 reps, carga moderada e amplitude confortável."),
            .init(name: "Seated Calf Raise", group: .calves, sets: 3, guidance: "12–15 reps, pausa breve no topo, descida controlada."),
            .init(name: "Suitcase March", group: .absCore, sets: 2, guidance: "10–12 passos por lado no lugar, com um haltere numa mão. Não inclines o tronco.")
        ]),
        HandballSession(id: "upper-b", name: "Superior B · Potência e hipertrofia", focus: "75–90 min · Segunda exposição à potência, peito e costas, força de rotação e braços.", movements: [
            .init(name: "Medicine Ball Chest Pass", group: .other, sets: 3, guidance: "Bloco atlético · 4 lançamentos com duas mãos a partir do peito e bola leve (por exemplo 1–2 kg), saída rápida e tronco estável. Reinicia entre reps, descansa 90–120 s. Só com bola adequada e parede/zona autorizada; deixa cair o ressalto. Sem condições: press no cabo 2 × 8, controlado, sem largar a pega; esta alternativa não equivale ao lançamento."),
            .init(name: "Incline Dumbbell Press", group: .chest, sets: 3, guidance: "8–12 reps, 2 reps em reserva."),
            .init(name: "Seated Cable Row", group: .back, sets: 3, guidance: "8–12 reps."),
            .init(name: "Lat Pulldown", group: .back, sets: 3, guidance: "8–12 reps. Alternativa: Pull-Up assistido."),
            .init(name: "Standing Cable Rotation", group: .absCore, sets: 2, guidance: "8–10 reps por lado. Carga moderada, roda pés e anca com o tronco, braços a acompanhar; regressa devagar. Sem puxões nem forçar a lombar. Aqui treinas força de rotação; no Pallof treinas resistir à rotação."),
            .init(name: "Dumbbell Lateral Raise", group: .shoulders, sets: 2, guidance: "12–15 reps."),
            .init(name: "Hammer Curl", group: .biceps, sets: 2, guidance: "10–12 reps."),
            .init(name: "Triceps Pushdown", group: .triceps, sets: 2, guidance: "10–15 reps."),
            .init(name: "Cable External Rotation", group: .shoulders, sets: 2, guidance: "12–15 reps por lado, leve e sem dor.")
        ])
    ]
}
