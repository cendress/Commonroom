import Foundation

@Observable
final class MockDataStore {
    var currentUser: User
    var communities: [Community]
    var posts: [Post]
    var commentsByPostID: [UUID: [Comment]]

    init() {
        let now = Date()

        let maya = User(
            id: UUID(uuidString: "10000000-0000-0000-0000-000000000001")!,
            displayName: "Maya Lin",
            handle: "mayalin",
            bio: "Product tinkerer, 35mm film shooter, and slow-morning espresso nerd. Always looking for thoughtful craft communities.",
            location: "Seattle, WA",
            avatarSymbol: "camera.aperture",
            avatarColorHex: "#4F46E5",
            joinedDate: now.addingTimeInterval(-86400 * 140),
            postCount: 2,
            followerCount: 184,
            followingCount: 92
        )
        self.currentUser = maya

        let authors: [UserSummary] = [
            UserSummary(id: UUID(uuidString: "10000000-0000-0000-0000-000000000002")!, displayName: "Devon Ortiz", handle: "devon_o", avatarSymbol: "film", avatarColorHex: "#D97706", roleBadge: "Host"),
            UserSummary(id: UUID(uuidString: "10000000-0000-0000-0000-000000000003")!, displayName: "Sora Takahashi", handle: "sora_builds", avatarSymbol: "swift", avatarColorHex: "#0EA5E9", roleBadge: "Maker"),
            UserSummary(id: UUID(uuidString: "10000000-0000-0000-0000-000000000004")!, displayName: "Nadia Kowalski", handle: "nadiak", avatarSymbol: "mountain.2.fill", avatarColorHex: "#10B981", roleBadge: nil),
            UserSummary(id: UUID(uuidString: "10000000-0000-0000-0000-000000000005")!, displayName: "Eliot Vance", handle: "eliotv", avatarSymbol: "cup.and.saucer.fill", avatarColorHex: "#92400E", roleBadge: "Roaster"),
            UserSummary(id: UUID(uuidString: "10000000-0000-0000-0000-000000000006")!, displayName: "Priya Nair", handle: "priyanair", avatarSymbol: "leaf.fill", avatarColorHex: "#16A34A", roleBadge: nil),
            UserSummary(id: UUID(uuidString: "10000000-0000-0000-0000-000000000007")!, displayName: "Callum Reid", handle: "callum_synth", avatarSymbol: "waveform.path.ecg", avatarColorHex: "#9333EA", roleBadge: nil),
            UserSummary(id: UUID(uuidString: "10000000-0000-0000-0000-000000000008")!, displayName: "Tessa Morales", handle: "tessasketches", avatarSymbol: "paintbrush.pointed.fill", avatarColorHex: "#E11D48", roleBadge: "Mod"),
            UserSummary(id: UUID(uuidString: "10000000-0000-0000-0000-000000000009")!, displayName: "Julian Park", handle: "jpark_reads", avatarSymbol: "book.pages.fill", avatarColorHex: "#2563EB", roleBadge: nil)
        ]

        let filmRoom = Community(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000001")!,
            name: "Film & Darkroom",
            slug: "film-darkroom",
            tagline: "35mm, medium format, and home developing notes.",
            description: "A friendly space for analog photographers sharing contact sheets, C-41 temperature tips, and favorite neighborhood photo walks.",
            category: .creative,
            iconName: "camera.filters",
            accentHex: "#D97706",
            memberCount: 14200,
            isJoined: true,
            isFeatured: true,
            guidelines: [
                "Include film stock and lens details when posting scans.",
                "Critique the frame kindly—focus on composition, light, and intent.",
                "No buy/sell listings outside the monthly gear thread."
            ],
            tags: ["35mm", "Medium Format", "Darkroom", "Portra"]
        )

        let espressoRoom = Community(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000002")!,
            name: "Home Espresso Lab",
            slug: "espresso-lab",
            tagline: "Dialing in shots, grinder mods, and pour-over recipes.",
            description: "Whether you pull lever shots or brew a quiet V60 every morning, share your brew ratios, water chemistry tweaks, and favorite local roasters.",
            category: .foodAndDrink,
            iconName: "cup.and.saucer.fill",
            accentHex: "#B45309",
            memberCount: 28600,
            isJoined: true,
            isFeatured: true,
            guidelines: [
                "Share dose, yield, and brew time when asking for troubleshooting.",
                "All budget setups are welcome—great coffee isn't price-gated."
            ],
            tags: ["Espresso", "Pour Over", "Grinders", "Roasters"]
        )

        let indieIOSRoom = Community(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000003")!,
            name: "Indie iOS Makers",
            slug: "indie-ios",
            tagline: "SwiftUI craft, side projects, and shipping small apps.",
            description: "Developers and designers building thoughtful Apple-platform apps. Weekly build logs, architecture tradeoffs, and App Store launch retrospectives.",
            category: .techAndCraft,
            iconName: "hammer.fill",
            accentHex: "#0284C7",
            memberCount: 9840,
            isJoined: true,
            isFeatured: true,
            guidelines: [
                "Share context with screenshots: what problem are you solving?",
                "Constructive feedback on UX and code structure is always encouraged."
            ],
            tags: ["SwiftUI", "Indie Apps", "Architecture", "Design"]
        )

        let trailRoom = Community(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000004")!,
            name: "Weekend Trail Runners",
            slug: "trail-runners",
            tagline: "Singletrack routes, pacing, and post-run bakery stops.",
            description: "Low-ego trail community focused on time on feet, muddy shoes, elevation gain, and discovering quiet loops near the city.",
            category: .outdoors,
            iconName: "figure.run",
            accentHex: "#059669",
            memberCount: 19400,
            isJoined: true,
            isFeatured: false,
            guidelines: [
                "Leave no trace and share current trail mud/snow conditions.",
                "Every pace belongs on the trail."
            ],
            tags: ["Trail Running", "Routes", "Gear", "PNW"]
        )

        let gardenRoom = Community(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000005")!,
            name: "Cozy Urban Gardening",
            slug: "urban-garden",
            tagline: "Balcony tomatoes, propagation swaps, and soil care.",
            description: "Turning fire escapes, sunny windowsills, and tiny patios into thriving green corners.",
            category: .outdoors,
            iconName: "leaf.fill",
            accentHex: "#16A34A",
            memberCount: 11700,
            isJoined: false,
            isFeatured: false,
            guidelines: [
                "Mention your hardiness zone or indoor light direction when asking for plant help."
            ],
            tags: ["Houseplants", "Balcony", "Propagation", "Herbs"]
        )

        let synthRoom = Community(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000006")!,
            name: "Analog Synth Collective",
            slug: "analog-synths",
            tagline: "Tape loops, modular patches, and bedroom studios.",
            description: "Sound design experiments, ambient sessions, hardware repair, and weekly one-synth challenge prompts.",
            category: .musicAndAudio,
            iconName: "waveform",
            accentHex: "#7C3AED",
            memberCount: 6320,
            isJoined: false,
            isFeatured: true,
            guidelines: [
                "Post patch notes alongside audio/video clips when possible."
            ],
            tags: ["Synths", "Modular", "Ambient", "Tape"]
        )

        let sketchRoom = Community(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000007")!,
            name: "City Sketchbook Club",
            slug: "sketchbook-club",
            tagline: "Plein air watercolors, fountain pens, and café sketches.",
            description: "Slow observation through ink and paper. Weekly prompts, travel palette setups, and weekend sketch walks.",
            category: .creative,
            iconName: "paintbrush.pointed.fill",
            accentHex: "#E11D48",
            memberCount: 8150,
            isJoined: false,
            isFeatured: false,
            guidelines: [
                "Finished pieces and messy thumbnail studies are equally welcome."
            ],
            tags: ["Sketchbook", "Watercolor", "Fountain Pens"]
        )

        let readsRoom = Community(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000008")!,
            name: "Slow Reads & Essays",
            slug: "slow-reads",
            tagline: "Longform essays, translated fiction, and reading notes.",
            description: "Thoughtful book discussions without spoiler anxiety or reading-speed pressure.",
            category: .booksAndCulture,
            iconName: "books.vertical.fill",
            accentHex: "#2563EB",
            memberCount: 16500,
            isJoined: false,
            isFeatured: false,
            guidelines: [
                "Tag plot spoilers clearly for books published in the last year."
            ],
            tags: ["Fiction", "Essays", "Book Club", "Annotations"]
        )

        let cooksRoom = Community(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000009")!,
            name: "Neighborhood Cooks",
            slug: "neighborhood-cooks",
            tagline: "Weeknight pantry dinners, sourdough, and family recipes.",
            description: "Practical, joyful home cooking—from 20-minute noodle bowls to Sunday braises.",
            category: .foodAndDrink,
            iconName: "fork.knife",
            accentHex: "#EA580C",
            memberCount: 22100,
            isJoined: false,
            isFeatured: false,
            guidelines: [
                "Write down substitutions that actually worked for you."
            ],
            tags: ["Pantry", "Sourdough", "Weeknight", "Seasonal"]
        )

        let bikeRoom = Community(
            id: UUID(uuidString: "20000000-0000-0000-0000-000000000010")!,
            name: "Minimalist Bike Touring",
            slug: "bike-touring",
            tagline: "Gravel overnighters, frame bags, and camp coffee.",
            description: "Packing light for two-day gravel escapes, route planning, and fixing flats in the rain.",
            category: .outdoors,
            iconName: "bicycle",
            accentHex: "#0D9488",
            memberCount: 5410,
            isJoined: false,
            isFeatured: false,
            guidelines: [
                "Share elevation profiles and water resupply stops when posting routes."
            ],
            tags: ["Bikepacking", "Gravel", "Routes"]
        )

        self.communities = [
            filmRoom, espressoRoom, indieIOSRoom, trailRoom, gardenRoom,
            synthRoom, sketchRoom, readsRoom, cooksRoom, bikeRoom
        ]

        func postID(_ index: Int) -> UUID {
            UUID(uuidString: String(format: "30000000-0000-0000-0000-%012d", index))!
        }

        // 21 posts (3 pages of 7 posts each)
        self.posts = [
            Post(
                id: postID(1),
                author: authors[0],
                community: filmRoom.summary,
                title: "Morning fog over Elliott Bay on HP5 pushed to 1600",
                body: "Took the Leica M2 out at 6:30 AM before the ferry rush. Pushed Ilford HP5 two stops in Microphen and loved how the grain held together in the shadows. Scanning with a macro lens setup gave way sharper edges than my old flatbed.",
                tags: ["hp5", "35mm", "blackandwhite"],
                createdAt: now.addingTimeInterval(-60 * 18),
                likeCount: 142,
                commentCount: 3,
                isLiked: false,
                isBookmarked: true,
                attachment: .visualCard(VisualCardAttachment(
                    title: "Contact Sheet #42 — Waterfront Fog",
                    caption: "35mm Summicron f/2 • 1/250s • Microphen 1+1",
                    symbolName: "camera.macro",
                    startHex: "#334155",
                    endHex: "#94A3B8"
                ))
            ),
            Post(
                id: postID(2),
                author: authors[1],
                community: indieIOSRoom.summary,
                title: "Why our first SwiftUI feed bug taught me to model request state explicitly",
                body: "Spend an afternoon reproducing race conditions between pull-to-refresh and infinite scroll. Looking back, representing loading, refreshing, and pagination with three independent booleans made it way too easy for stale responses to win.",
                tags: ["swiftui", "concurrency", "architecture"],
                createdAt: now.addingTimeInterval(-60 * 47),
                likeCount: 218,
                commentCount: 2,
                isLiked: true,
                isBookmarked: true,
                attachment: .linkPreview(LinkPreviewAttachment(
                    title: "Notes on Cancellable Feed Pagination in Swift",
                    domain: "engineering.commonroom.local",
                    summary: "Practical patterns for cursor stability, deduplication, and non-destructive error banners.",
                    symbolName: "doc.text.magnifyingglass"
                ))
            ),
            Post(
                id: postID(3),
                author: authors[3],
                community: espressoRoom.summary,
                title: "Dialing in a washed Ethiopian single origin without channeling",
                body: "Dropped brew temp down to 91°C and switched from 18g to 17.5g in the basket. Pulling a 1:2.3 ratio in 27 seconds completely opened up the bergamot and peach notes without any astringency at the finish.",
                tags: ["dialin", "ethiopia", "espresso"],
                createdAt: now.addingTimeInterval(-60 * 95),
                likeCount: 89,
                commentCount: 2,
                isLiked: false,
                isBookmarked: false,
                attachment: .checklist(ChecklistAttachment(
                    heading: "Morning Shot Recipe",
                    items: [
                        "17.5g in → 40g out",
                        "91°C • 5s low-pressure pre-infusion",
                        "Total shot time: 27 seconds"
                    ]
                ))
            ),
            Post(
                id: postID(4),
                author: authors[2],
                community: trailRoom.summary,
                title: "Tiger Mountain east ridge is finally dry above 2,000 ft",
                body: "Ran a mellow 11-mile loop starting at 7 AM. Zero snow left on the upper switchbacks and only two small mud patches near the creek crossing. Also tested soft flasks with ginger chews—zero stomach slosh.",
                tags: ["trailreport", "singletrack", "gear"],
                createdAt: now.addingTimeInterval(-3600 * 3),
                likeCount: 76,
                commentCount: 1,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(5),
                author: maya.summary,
                community: indieIOSRoom.summary,
                title: "Sharing early sketches of a community-first social feed",
                body: "Trying to keep the interface calm: no algorithmic rage bait, clear community context pills on every post, and generous whitespace. Next up on my plate is hardening pagination and offline bookmarks.",
                tags: ["design", "mvp", "ios17"],
                createdAt: now.addingTimeInterval(-3600 * 5),
                likeCount: 164,
                commentCount: 2,
                isLiked: true,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(6),
                author: authors[5],
                community: synthRoom.summary,
                title: "Built a 4-track cassette loop sketch using just one monosynth",
                body: "Recorded three harmony layers onto a thrift-store dictation cassette, pitched it down 20% with a DIY speed pot, and ran the return through a spring reverb tank. Imperfect flutter makes everything sound warm.",
                tags: ["tapeloops", "ambient", "diy"],
                createdAt: now.addingTimeInterval(-3600 * 7),
                likeCount: 131,
                commentCount: 1,
                isLiked: false,
                isBookmarked: true,
                attachment: .visualCard(VisualCardAttachment(
                    title: "Tape Study 09 — Rain on Tin",
                    caption: "Cassette 4-track • Spring Reverb • 04:12",
                    symbolName: "waveform.and.mic",
                    startHex: "#6D28D9",
                    endHex: "#EC4899"
                ))
            ),
            Post(
                id: postID(7),
                author: authors[6],
                community: sketchRoom.summary,
                title: "Pocket watercolor kit for 15-minute lunch sketches",
                body: "Slimmed my daily carry down to six half-pans, a water brush, and a Fude nib fountain pen. Having less choice makes me start sketching twice as fast instead of fussing over colors.",
                tags: ["sketchbook", "edc", "watercolor"],
                createdAt: now.addingTimeInterval(-3600 * 9),
                likeCount: 94,
                commentCount: 0,
                isLiked: false,
                isBookmarked: false,
                attachment: .checklist(ChecklistAttachment(
                    heading: "Pocket Kit Breakdown",
                    items: [
                        "Warm + Cool Yellow, Ultramarine, Burnt Sienna, Phthalo Blue, Rose",
                        "A6 cold-press stitched notebook",
                        "Sailor Fude De Mannen 55°"
                    ]
                ))
            ),
            // Page 2 starts here (index 7)
            Post(
                id: postID(8),
                author: authors[7],
                community: readsRoom.summary,
                title: "Re-reading Ursula K. Le Guin's essays on craft and attention",
                body: "There is a paragraph in 'The Wave in the Mind' about rhythm in prose that feels just as true for software design and music. Curious what short essay collections people return to every few years.",
                tags: ["essays", "craft", "readinglist"],
                createdAt: now.addingTimeInterval(-3600 * 12),
                likeCount: 112,
                commentCount: 1,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(9),
                author: authors[4],
                community: gardenRoom.summary,
                title: "First Sungold cherry tomatoes blushing on a north-west balcony",
                body: "Added a 15-inch clip-on full spectrum bar to supplement late afternoon light and swapped to fabric grow bags. Zero blossom end rot this season thanks to consistent bottom watering.",
                tags: ["tomatoes", "balcony", "sungold"],
                createdAt: now.addingTimeInterval(-3600 * 15),
                likeCount: 68,
                commentCount: 0,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(10),
                author: authors[3],
                community: cooksRoom.summary,
                title: "15-minute crispy chili oil udon when the fridge looks empty",
                body: "Frozen sanuki udon, toasted sesame paste, black vinegar, scallions, and a soft jammy egg. Total cleanup is one pot and one bowl—easily my most-cooked Tuesday dinner.",
                tags: ["weeknight", "noodles", "pantry"],
                createdAt: now.addingTimeInterval(-3600 * 19),
                likeCount: 195,
                commentCount: 1,
                isLiked: true,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(11),
                author: authors[0],
                community: filmRoom.summary,
                title: "Reminder: check your light seals before packing film for travel",
                body: "Saved a roll of Gold 200 just in time after noticing tiny crumbles along the hinge channel of my Olympus OM-1. A $6 sheet of self-adhesive craft foam and 20 minutes with toothpicks fixed it cleanly.",
                tags: ["repair", "om1", "tips"],
                createdAt: now.addingTimeInterval(-3600 * 24),
                likeCount: 83,
                commentCount: 0,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(12),
                author: authors[2],
                community: bikeRoom.summary,
                title: "Packing list for a 90-mile coastal gravel overnighter",
                body: "Skipped the rear rack this time and fit my quilt, bivy, and stove inside a 9L handlebar roll + half frame bag. Bike felt super nimble on steep fire-road climbs.",
                tags: ["bikepacking", "gearlist", "gravel"],
                createdAt: now.addingTimeInterval(-3600 * 28),
                likeCount: 107,
                commentCount: 0,
                isLiked: false,
                isBookmarked: false,
                attachment: .checklist(ChecklistAttachment(
                    heading: "Sub-5kg Camp Setup",
                    items: [
                        "20°F down quilt + breathable bivy",
                        "Titanium mug + pocket stove",
                        "2x 750ml bottles + filter straw"
                    ]
                ))
            ),
            Post(
                id: postID(13),
                author: authors[1],
                community: indieIOSRoom.summary,
                title: "SwiftData vs lightweight SQLite for an offline-first feed cache?",
                body: "Debating whether to adopt SwiftData early or start with a clean local cache protocol backed by JSON/SQLite so model migrations stay predictable. Interested in what's bitten people in production.",
                tags: ["persistence", "swiftdata", "ios"],
                createdAt: now.addingTimeInterval(-3600 * 32),
                likeCount: 151,
                commentCount: 2,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(14),
                author: authors[6],
                community: sketchRoom.summary,
                title: "Sunday café sketching meetup notes — 12 people showed up!",
                body: "We filled an entire long wooden table near the window, traded fountain pen inks, and did three 10-minute blind contour warmups before everyone wandered outside to draw storefronts.",
                tags: ["meetup", "community", "ink"],
                createdAt: now.addingTimeInterval(-3600 * 37),
                likeCount: 129,
                commentCount: 0,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            ),
            // Page 3 starts here (index 14)
            Post(
                id: postID(15),
                author: authors[3],
                community: espressoRoom.summary,
                title: "Does water remineralization actually make a blind-taste difference?",
                body: "Ran a triangular cupping at home with tap water vs. magnesium-buffered distilled water using the exact same washed Colombian Caturra. 3 out of 3 times the buffered cup tasted noticeably sweeter.",
                tags: ["water", "cupping", "science"],
                createdAt: now.addingTimeInterval(-3600 * 44),
                likeCount: 147,
                commentCount: 1,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(16),
                author: maya.summary,
                community: trailRoom.summary,
                title: "Post-run cardamom buns & cold brew loop in Ballard",
                body: "Mapped a flat 6-mile canal route that ends two blocks from the bakery. Perfect shakeout run for anyone nursing sore calves after yesterday's long climb.",
                tags: ["shakeout", "route", "bakery"],
                createdAt: now.addingTimeInterval(-3600 * 50),
                likeCount: 91,
                commentCount: 0,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(17),
                author: authors[5],
                community: synthRoom.summary,
                title: "Field recording tip: wind jammies and hiding a small stereo mic in pine needles",
                body: "Placed a tiny recorder under a cedar bench during light drizzle. The natural high-frequency damping from wet moss made the cleanest ambient bed I've captured all year.",
                tags: ["fieldrecording", "sounddesign", "nature"],
                createdAt: now.addingTimeInterval(-3600 * 58),
                likeCount: 74,
                commentCount: 0,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(18),
                author: authors[7],
                community: readsRoom.summary,
                title: "What book helped you fall back in love with reading after a slump?",
                body: "Mine was Piranesi—short chapters, eerie architecture, and zero wasted sentences. Would love to collect a thread of compact, immersive recommendations.",
                tags: ["recommendations", "fiction", "thread"],
                createdAt: now.addingTimeInterval(-3600 * 66),
                likeCount: 204,
                commentCount: 1,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(19),
                author: authors[4],
                community: gardenRoom.summary,
                title: "Rooting Thai basil cuttings from grocery store bunches",
                body: "Just snip below a node, strip the bottom leaves, and pop them in a jar by an east window. Roots appeared in 6 days and they're already happier than seed-grown starts.",
                tags: ["propagation", "herbs", "kitchen"],
                createdAt: now.addingTimeInterval(-3600 * 74),
                likeCount: 118,
                commentCount: 0,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(20),
                author: authors[3],
                community: cooksRoom.summary,
                title: "Fermenting leftover green tomato trimmings into a bright hot sauce",
                body: "3% sea salt brine, two garlic cloves, and a charred jalapeño for 8 days. Blended smooth with a splash of apple cider vinegar—tastes incredible on breakfast tacos.",
                tags: ["fermentation", "hotsauce", "zerowaste"],
                createdAt: now.addingTimeInterval(-3600 * 82),
                likeCount: 88,
                commentCount: 0,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            ),
            Post(
                id: postID(21),
                author: authors[2],
                community: bikeRoom.summary,
                title: "Quiet ferry-to-forest loop if you have one free Saturday",
                body: "Take the 8:10 AM boat across, ride 24 miles on packed logging roads past two alpine lakes, and catch the 4:30 PM ferry back with fish & chips on the deck.",
                tags: ["ferry", "dayride", "pnw"],
                createdAt: now.addingTimeInterval(-3600 * 96),
                likeCount: 136,
                commentCount: 0,
                isLiked: false,
                isBookmarked: false,
                attachment: nil
            )
        ]

        self.commentsByPostID = [
            postID(1): [
                Comment(
                    id: UUID(),
                    postID: postID(1),
                    author: authors[6],
                    body: "That tonal separation in the water is unreal. Do you pre-soak before Microphen?",
                    createdAt: now.addingTimeInterval(-60 * 12),
                    likeCount: 9
                ),
                Comment(
                    id: UUID(),
                    postID: postID(1),
                    author: authors[0],
                    body: "No pre-soak—just gentle inversions every 60 seconds at 20°C.",
                    createdAt: now.addingTimeInterval(-60 * 7),
                    likeCount: 5
                ),
                Comment(
                    id: UUID(),
                    postID: postID(1),
                    author: maya.summary,
                    body: "Adding Microphen to my next darkroom order, been meaning to test HP5 at 1600.",
                    createdAt: now.addingTimeInterval(-60 * 3),
                    likeCount: 3
                )
            ],
            postID(2): [
                Comment(
                    id: UUID(),
                    postID: postID(2),
                    author: maya.summary,
                    body: "Haha, I'm literally staring at three booleans in our feed view model right now.",
                    createdAt: now.addingTimeInterval(-60 * 31),
                    likeCount: 14
                ),
                Comment(
                    id: UUID(),
                    postID: postID(2),
                    author: authors[1],
                    body: "Request tokens + cancelling previous refresh/pagination tasks solves 90% of the chaos!",
                    createdAt: now.addingTimeInterval(-60 * 22),
                    likeCount: 11
                )
            ],
            postID(3): [
                Comment(
                    id: UUID(),
                    postID: postID(3),
                    author: authors[4],
                    body: "91°C on light-medium washed Ethiopians is my sweet spot too.",
                    createdAt: now.addingTimeInterval(-60 * 60),
                    likeCount: 4
                ),
                Comment(
                    id: UUID(),
                    postID: postID(3),
                    author: authors[7],
                    body: "Going to try 17.5g tomorrow morning—my 18g basket has been choking slightly.",
                    createdAt: now.addingTimeInterval(-60 * 41),
                    likeCount: 2
                )
            ],
            postID(5): [
                Comment(
                    id: UUID(),
                    postID: postID(5),
                    author: authors[1],
                    body: "Love the community context badges. Feels way calmer than typical feeds.",
                    createdAt: now.addingTimeInterval(-3600 * 4),
                    likeCount: 8
                ),
                Comment(
                    id: UUID(),
                    postID: postID(5),
                    author: authors[6],
                    body: "Seconding this—keeping post cards readable makes long threads enjoyable again.",
                    createdAt: now.addingTimeInterval(-3600 * 3),
                    likeCount: 6
                )
            ],
            postID(13): [
                Comment(
                    id: UUID(),
                    postID: postID(13),
                    author: authors[5],
                    body: "Protocol behind a simple local cache has saved us every time we refactored models.",
                    createdAt: now.addingTimeInterval(-3600 * 29),
                    likeCount: 7
                ),
                Comment(
                    id: UUID(),
                    postID: postID(13),
                    author: maya.summary,
                    body: "Agreed—keeping storage behind a protocol lets us iterate on views first.",
                    createdAt: now.addingTimeInterval(-3600 * 27),
                    likeCount: 5
                )
            ]
        ]
    }

    var joinedCommunityIDs: Set<UUID> {
        Set(communities.filter(\.isJoined).map(\.id))
    }

    func updateBookmark(postID: UUID, isBookmarked: Bool) {
        if let index = posts.firstIndex(where: { $0.id == postID }) {
            posts[index].isBookmarked = isBookmarked
        }
    }
}
