import SwiftUI

public struct TemplatesListView: View {
    @ObservedObject var gymStore = GymStore.shared
    @Environment(\.dismiss) private var dismiss
    @State private var isShowingCreateSheet: Bool = false
    
    public var body: some View {
        List {
            ForEach(gymStore.templates) { template in
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(template.name)
                                .font(.system(.headline, design: .rounded, weight: .bold))
                                .foregroundStyle(.primary)
                            
                            if let notes = template.notes {
                                Text(notes)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        
                        Spacer()
                        
                        if template.isCustom {
                            Text("Custom")
                                .font(.caption2.bold())
                                .padding(.horizontal, 6)
                                .padding(.vertical, 3)
                                .background(Color.orange.opacity(0.15))
                                .foregroundStyle(.orange)
                                .clipShape(Capsule())
                        }
                    }
                    
                    // Exercise count and names
                    let exerciseNames = template.exerciseIds.compactMap { id in
                        gymStore.exercises.first(where: { $0.id == id })?.name
                    }
                    
                    if !exerciseNames.isEmpty {
                        Text(exerciseNames.joined(separator: " • "))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                    }
                    
                    HStack {
                        Text("\(template.exerciseIds.count) exercises")
                            .font(.caption2)
                            .foregroundStyle(.tertiary)
                        
                        Spacer()
                        
                        Button {
                            gymStore.loadTemplateIntoToday(template)
                            dismiss()
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "play.fill")
                                    .font(.caption2)
                                Text("Start")
                                    .font(.caption.bold())
                            }
                            .padding(.horizontal, 14)
                            .padding(.vertical, 6)
                            .background(Color.accentColor)
                            .foregroundStyle(.white)
                            .clipShape(Capsule())
                        }
                    }
                }
                .padding(.vertical, 6)
                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                    if template.isCustom {
                        Button(role: .destructive) {
                            gymStore.deleteTemplate(template)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Workout Templates")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    isShowingCreateSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $isShowingCreateSheet) {
            CreateTemplateSheet()
        }
    }
}

struct HandballPlanView: View {
    @ObservedObject private var gymStore = GymStore.shared
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        List {
            Section("Músculo + preparação atlética") {
                Text(HandballPlan.introduction)
                Text("Este plano constrói uma base física. O regresso ao jogo exige depois exposição gradual a remates, mudanças de direção e contacto no campo. Se regressas de lesão, adapta-o com o teu fisioterapeuta.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            Section("A tua semana") {
                Text(HandballPlan.schedule)
            }
            Section("Cada sessão · 75–90 minutos") {
                Text(HandballPlan.sessionTiming)
            }
            Section("Como começar e progredir · 8 semanas") {
                Text(HandballPlan.progression)
            }
            Section("Potência e mudanças de direção") {
                Text(HandballPlan.athleticProgression)
                Text(HandballPlan.transfer)
            }
            Section("Como avaliar a evolução") {
                Text(HandballPlan.monitoring)
            }
            Section("Como usar os teus 10 metros") {
                Text(HandballPlan.gymSpace)
            }
            Section("4 sessões no ginásio") {
                ForEach(HandballPlan.sessions) { session in
                    NavigationLink {
                        List {
                            Section {
                                Text(session.focus)
                                Text("Séries abaixo: volume das semanas 3–6. Semanas 1–2: 2 séries nos exercícios atléticos; na força retira uma série aos exercícios com 3–4 séries, mantendo os de 2. Faz potência antes dos pesos. As reps por lado aplicam-se aos dois lados. Consulta a progressão de 8 semanas no plano.")
                                    .font(.footnote)
                                    .foregroundStyle(.secondary)
                            }
                            Section("Exercícios por ordem") {
                                ForEach(session.movements) { movement in
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(movement.name).font(.headline)
                                        Text("\(movement.sets) séries · \(movement.guidance)")
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                    }
                                    .padding(.vertical, 4)
                                }
                            }
                            Section {
                                Button("Adicionar ao treino de hoje") {
                                    gymStore.appendHandballSession(session)
                                    dismiss()
                                }
                                Text("Acrescenta os exercícios e as notas sem apagar os teus registos. Preenche apenas as cargas e repetições que fizeres; remove as séries extra durante a adaptação.")
                                    .font(.footnote)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .navigationTitle(session.name)
                        .navigationBarTitleDisplayMode(.inline)
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(session.name).font(.headline)
                            Text(session.focus).font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
            }
            Section("Ao acordar · 7 minutos") {
                Text("Mobilidade suave, sem dor nem insistir no limite. Faz uma passagem; com as transições fica dentro dos 5–10 min. Não substitui o aquecimento do treino.")
                    .font(.subheadline)
                ForEach(HandballPlan.mobility, id: \.self) { step in
                    Text(step)
                }
            }
            Section("Referências") {
                Link("EHF · Preparação e prevenção de lesões", destination: URL(string: "https://ehfeuro.eurohandball.com/news/en/ehf-releases-manual-to-help-in-injury-prevention/")!)
                Link("Estudo · Saltos e mudanças de direção", destination: URL(string: "https://pubmed.ncbi.nlm.nih.gov/30273284/")!)
                Link("Estudo · Treino com bola medicinal e velocidade de remate", destination: URL(string: "https://pubmed.ncbi.nlm.nih.gov/26102258/")!)
                Link("OSTRC · Programa de ombro para andebol", destination: URL(string: "https://fittoplay.org/globalassets/documents/exercise-programs/sports/handball/ostrc_shoulder-injury-prevention-program.pdf")!)
                Text("Princípios de referência; esta proposta não é uma reprodução dos protocolos nem garante prevenção de lesões.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Regresso ao andebol")
        .navigationBarTitleDisplayMode(.inline)
    }
}
