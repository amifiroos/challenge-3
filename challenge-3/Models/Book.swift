//
//  Book.swift
//  challenge-3
//

import Foundation

struct Book: Identifiable, Hashable, Codable {
    let id: UUID
    let title: String
    let author: String
    let coverImage: String
    let rating: Double
    let pages: Int
    let genre: String
    let synopsis: String
    var isCurrentlyReading: Bool
    var isToBeRead: Bool
    var progress: Double // 0.0 to 1.0
    var currentPage: Int
    var timeReadMinutes: Int
    var lastReadDate: Date?
    
    init(id: UUID = UUID(),
         title: String,
         author: String,
         coverImage: String,
         rating: Double,
         pages: Int,
         genre: String,
         synopsis: String,
         isCurrentlyReading: Bool = false,
         isToBeRead: Bool = false,
         progress: Double = 0.0,
         currentPage: Int = 0,
         timeReadMinutes: Int = 0,
         lastReadDate: Date? = nil) {
        self.id = id
        self.title = title
        self.author = author
        self.coverImage = coverImage
        self.rating = rating
        self.pages = pages
        self.genre = genre
        self.synopsis = synopsis
        self.isCurrentlyReading = isCurrentlyReading
        self.isToBeRead = isToBeRead
        self.progress = progress
        self.currentPage = currentPage
        self.timeReadMinutes = timeReadMinutes
        self.lastReadDate = lastReadDate
    }
}

extension Book {
    static var sampleBooks: [Book] = [
        Book(
            title: "The Poppy War",
            author: "R.F. Kuang",
            coverImage: "thepoppywar_cover2",
            rating: 4.9,
            pages: 544,
            genre: "Fantasy",
            synopsis: "Rin, a war orphan from the rural Rooster Province, shocks everyone when she passes the Keju—the empire-wide test to find the most talented youth to study at the elite Sinegard Academy. There, she discovers a deadly aptitude for shamanism and the martial arts. Under the tutelage of the school's eccentric lore master, Rin learns how to summon the power of the Phoenix, a volatile god of fire. As war looms with the neighboring Federation of Mugen, Rin must decide if she will unleash this dark power to save her nation, even if it cost her humanity.",
            isCurrentlyReading: true,
            isToBeRead: false,
            progress: 0.6,
            currentPage: 326,
            timeReadMinutes: 180,
            lastReadDate: Date()
        ),
        Book(
            title: "The Alchemist",
            author: "Paulo Coelho",
            coverImage: "thealchemist_cover_2",
            rating: 4.8,
            pages: 163,
            genre: "Literature",
            synopsis: "The Alchemist is the magical story of Santiago, an Andalusian shepherd boy who yearns to travel in search of a worldly treasure as extravagant as any ever found. From his home in Spain he journeys to the markets of Tangiers and across the Egyptian desert to a fateful encounter with the alchemist. The story of the treasures Santiago finds along the way teaches us about the essential wisdom of listening to our hearts, learning to read the omens strewn along life's path, and, above all, following our dreams.",
            isCurrentlyReading: false,
            isToBeRead: true,
            progress: 0.0,
            currentPage: 0,
            timeReadMinutes: 0
        ),
        Book(
            title: "Ruthless Vows",
            author: "Rebecca Ross",
            coverImage: "ruthlessvow_cover",
            rating: 4.7,
            pages: 432,
            genre: "Romance",
            synopsis: "Two weeks have passed since Iris Winnow returned home bruised and heartbroken from the front, but the war is far from over. Roman is missing, lost behind enemy lines with no memory of his past, writing articles for the enemy under a magical compulsion. When Iris receives a message from Roman through their magical typewriters, she will risk everything to reconnect and help Roman regain his memory, even if it means stepping directly into the path of the warring gods.",
            isCurrentlyReading: false,
            isToBeRead: true,
            progress: 0.0,
            currentPage: 0,
            timeReadMinutes: 0
        ),
        Book(
            title: "Babel",
            author: "R.F. Kuang",
            coverImage: "babel_cover_2",
            rating: 4.9,
            pages: 545,
            genre: "Fantasy",
            synopsis: "Traduttore, traditore: An act of translation is always an act of betrayal. In 1828, a cholera orphan named Robin Swift is brought to London by the mysterious Professor Lovell. There, he trains for years in Latin, Ancient Greek, and Chinese, all in preparation for the day he'll enroll in Oxford University's prestigious Royal Institute of Translation—also known as Babel. Babel is the world's center for translation and, more importantly, silver-working: the art of manifesting the meaning lost in translation using enchanted silver bars. As Robin learns, silver-working powers the British Empire, and translation is the ultimate tool of colonization.",
            isCurrentlyReading: false,
            isToBeRead: true,
            progress: 0.0,
            currentPage: 0,
            timeReadMinutes: 0
        ),
        Book(
            title: "Yellowface",
            author: "R.F. Kuang",
            coverImage: "yellowface_cover_2",
            rating: 4.6,
            pages: 320,
            genre: "Literature",
            synopsis: "Athena Liu is a literary darling and June Hayward is literally nobody. When June witnesses Athena’s death in a freak accident, she acts on impulse: she steals Athena’s just-finished masterpiece, a novel about the unsung contributions of Chinese laborers during World War I. June edits it and sends it to her agent as her own work, rebranding herself as Juniper Song. What follows is a dark, satirical descent into the publishing world, social media outrage, cultural appropriation, and the lengths people will go to protect their secrets.",
            isCurrentlyReading: true,
            isToBeRead: false,
            progress: 0.25,
            currentPage: 80,
            timeReadMinutes: 45,
            lastReadDate: Date().addingTimeInterval(-86400)
        )
        
    ]
}
