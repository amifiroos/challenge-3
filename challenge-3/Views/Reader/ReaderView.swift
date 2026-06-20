//
//  ReaderView.swift
//  challenge-3
//

import SwiftUI

struct ReaderView: View {
    let book: Book
    @Environment(BookStore.self) private var store
    @Environment(\.dismiss) var dismiss
    
    @State private var showingSettings = false
    @State private var readingProgress: Double = 0.0
    @State private var hasUpdatedProgress = false
    
    var body: some View {
        ZStack {
            // Theme Background
            store.readerTheme.backgroundColor
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Reader Navigation Bar
                HStack {
                    Button(action: {
                        // Save progress on close
                        saveCurrentProgress()
                        dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.title3.bold())
                            .foregroundStyle(store.readerTheme.textColor)
                            .frame(width: 44, height: 44)
                    }
                    
                    Spacer()
                    
                    Text(book.title)
                        .font(.subheadline.bold())
                        .foregroundStyle(store.readerTheme.textColor.opacity(0.8))
                        .lineLimit(1)
                    
                    Spacer()
                    
                    Button(action: {
                        showingSettings = true
                    }) {
                        Image(systemName: "textformat.size")
                            .font(.title3)
                            .foregroundStyle(store.readerTheme.textColor)
                            .frame(width: 44, height: 44)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                
                // Book Content
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Chapter 1")
                            .font(store.readerFont.font(size: store.readerFontSize * 1.4).bold())
                            .foregroundStyle(store.readerTheme.textColor)
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding(.vertical, 24)
                        
                        Text(chapterContent)
                            .font(store.readerFont.font(size: store.readerFontSize))
                            .foregroundStyle(store.readerTheme.textColor)
                            .lineSpacing(store.readerFontSize * 0.4)
                            .multilineTextAlignment(.leading)
                    }
                    .padding(.horizontal, 28)
                    .padding(.bottom, 40)
                }
                
                // Reader Bottom Indicator (Smooth page switcher arrows)
                HStack(spacing: 20) {
                    // Previous Page Button
                    Button(action: {
                        changePage(by: -1)
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.title3.bold())
                            .foregroundStyle(store.readerTheme.textColor)
                            .frame(width: 44, height: 44)
                            .contentShape(Rectangle())
                    }
                    .disabled(currentPageNumber <= 0)
                    .opacity(currentPageNumber <= 0 ? 0.3 : 1.0)
                    .accessibilityLabel(Text("Previous page"))
                    
                    Spacer()
                    
                    VStack(spacing: 4) {
                        Text("Page \(currentPageNumber) of \(book.pages)")
                            .font(.subheadline.bold())
                            .foregroundStyle(store.readerTheme.textColor)
                        
                        Text("\(Int(readingProgress * 100))% Read")
                            .font(.caption)
                            .foregroundStyle(store.readerTheme.textColor.opacity(0.6))
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel(Text("Page \(currentPageNumber) of \(book.pages), \(Int(readingProgress * 100)) percent read"))
                    
                    Spacer()
                    
                    // Next Page Button
                    Button(action: {
                        changePage(by: 1)
                    }) {
                        Image(systemName: "chevron.right")
                            .font(.title3.bold())
                            .foregroundStyle(store.readerTheme.textColor)
                            .frame(width: 44, height: 44)
                            .contentShape(Rectangle())
                    }
                    .disabled(currentPageNumber >= book.pages)
                    .opacity(currentPageNumber >= book.pages ? 0.3 : 1.0)
                    .accessibilityLabel(Text("Next page"))
                }
                .padding(.horizontal, 28)
                .padding(.bottom, 20)
                .background(store.readerTheme.backgroundColor)
            }
        }
        .statusBarHidden(true)
        .onAppear {
            readingProgress = book.progress
        }
        .sheet(isPresented: $showingSettings) {
            ThemeSettingsSheet()
                .presentationDetents([.fraction(0.42)])
                .presentationDragIndicator(.visible)
        }
    }
    
    private var currentPageNumber: Int {
        Int(readingProgress * Double(book.pages))
    }
    
    private func changePage(by amount: Int) {
        let targetPage = max(0, min(book.pages, currentPageNumber + amount))
        readingProgress = book.pages > 0 ? Double(targetPage) / Double(book.pages) : 0.0
        hasUpdatedProgress = true
    }
    
    private func saveCurrentProgress() {
        let pagesRead = currentPageNumber
        // Simulate reading speed (adds 5 minutes when progress changes)
        let addedMinutes = hasUpdatedProgress ? 5 : 0
        store.updateProgress(for: book.id, progress: readingProgress, currentPage: pagesRead, addMinutes: addedMinutes)
    }
    
    // Custom book excerpts to make the app premium and realistic
    private var chapterContent: String {
        switch book.title {
        case "The Poppy War":
            return """
            The Keju was a test that separated the dreamers from the realistic. For Rin, it was the only way to escape the fate her foster parents had planned for her—marriage to a disgusting old merchant three times her age.
            
            She had studied until her eyes bled, memorizing the classics, the histories, and the treatises of the military strategist Sunzi. She burned her skin with candle wax to stay awake, working through the freezing winter nights of the Rooster Province.
            
            When the lists were posted, nobody believed it. Rin, a war orphan of no lineage, had placed first in the entire province. Her score was high enough to secure her admission to Sinegard Academy, the most prestigious military school in the Nikara Empire.
            
            But entering Sinegard was only the first battle. The school was filled with the children of generals and warlords, who looked down on Rin's dark skin and poor origin. Her instructors were harsh, demanding absolute excellence in martial arts, strategy, and lore.
            
            As Rin struggled to survive, she caught the attention of Master Jiang, the eccentric, apparently mad teacher of Lore. Jiang would guide her toward a ancient, forbidden force: the power of the shaman, who could call upon the gods of the Pantheon. But calling the gods came at a terrible price, one that would force Rin to face the fire of the Phoenix.
            """
            
        case "The Alchemist":
            return """
            The boy's name was Santiago. He arrived with his herd of sheep at an abandoned church just as dusk was falling. The roof had fallen in long ago, and a sycamore had grown on the spot where the sacristy had once stood.
            
            He decided to spend the night there. He saw to it that all the sheep entered through the ruined gate, and then he laid some planks across it to prevent the flock from wandering away during the night.
            
            He swept the floor with his jacket and lay down, using the book he had just finished reading as a pillow. He told himself that he would have to start reading thicker books: they lasted longer and made more comfortable pillows.
            
            When he awoke, it was still dark. Looking up, he could see the stars through the half-ruined roof. He wanted to sleep a bit longer, but his sheep began to stir. They seemed to have an internal clock that told them the sun was about to rise, and that it was time to find water and pasture.
            
            He had been traveling the fields of Andalusia for two years, and he knew every city and town in the region. That was the great appeal of being a shepherd: he could wander wherever he pleased.
            """
            
        case "Ruthless Vows":
            return """
            The letters kept Iris anchored to the world, even when the sirens screamed and the sky burned with the fury of warring gods.
            
            Iris adjusted the carriage of her typewriter, her fingers flying across the keys. Each stroke was a whisper sent into the void, hoping it would find Roman on the other side. She did not care that he was trapped behind enemy lines, nor that his memory had been stolen by a god’s cruel enchantment.
            
            "My dearest Roman," she wrote, "the autumn is settling over Oath, and the trees are shedding their golden armor. The city feels hollow without you, but I write because it is the only way I can still hear your voice."
            
            She rolled the paper out, folded it twice, and slipped it into the sliding drawer of the magic wardrobe. Within seconds, the paper vanished, dissolved into the silver threads of magic that bound their typewriters together.
            
            Miles away, in a room draped in dark banners, Roman sat at a mahogany desk. A soft chime rang from his drawer. He opened it to find a fresh sheet of paper, the ink still warm. He read the words, a strange ache bloomed in his chest—a memory trying to break through the fog.
            """
            
        case "Babel":
            return """
            It was a dark, rain-swept morning in Canton when the carriage arrived to take Robin away from everything he had ever known.
            
            He stood beside the tall, imposing figure of Professor Lovell, holding a single wooden chest containing all his earthly possessions. His mother had passed away only days before from the cholera outbreak, and Robin felt like a ghost himself, floating through the cold rooms of the consulate.
            
            "You must forget your Chinese name," the Professor had told him in a voice as cold as the English rain. "From now on, you are Robin Swift. You will speak only English, Latin, and Greek. If you work hard, one day you will see the silver towers of Oxford."
            
            Years of intense tutoring followed in a quiet house in London. Robin memorized declensions, translated passages of Homer, and studied the subtle shifts in meaning between languages. He learned that translation was not just changing words, but carrying a soul from one culture to another.
            
            When he finally arrived at Oxford, the sheer scale of the Royal Institute of Translation—known to everyone as Babel—took his breath away. The central tower rose like a silver needle into the clouds, housing thousands of scholars who worked the magic of the silver bars.
            """
            
        case "Yellowface":
            return """
            Athena Liu is the kind of writer who makes you want to throw your typewriter out the window. She is young, beautiful, incredibly talented, and has a multi-book deal with a major publisher.
            
            I, June Hayward, am the kind of writer who gets a tiny advance, a paperback release that nobody notices, and a day job tutoring high school students to pay the rent.
            
            We went to Yale together. We both graduated with dreams of taking the literary world by storm. But while Athena’s career took off like a rocket, mine crashed on the launchpad. We still hang out occasionally, mostly because I’m one of the few people from college who doesn’t treat her like a celebrity.
            
            But tonight, everything changed.
            
            We were at Athena’s apartment, celebrating her latest television deal. She had just finished a draft of her new novel, a massive historical epic about the Chinese Labour Corps in World War I. Then, she choked on a pancake. It was a freak accident. I tried to help her, but by the time the paramedics arrived, it was too late.
            
            Before I left her apartment, I saw the manuscript sitting on her desk. The only copy in existence. I put it in my bag. I told myself I was just going to read it. I told myself I was protecting her legacy.
            """
            
        default:
            return """
            Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.
            
            Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.
            
            Sunt in culpa qui officia deserunt mollit anim id est laborum. Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.
            
            Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.
            """
        }
    }
}

#Preview {
    ReaderView(book: Book.sampleBooks[0])
        .environment(BookStore())
}
