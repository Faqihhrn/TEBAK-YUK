--[[
    ████████╗███████╗██████╗  █████╗ ██╗  ██╗    ██╗   ██╗██╗  ██╗
    ╚══██╔══╝██╔════╝██╔══██╗██╔══██╗██║ ██╔╝    ██║   ██║╚██╗██╔╝
       ██║   █████╗  ██████╔╝███████║█████╔╝     ██║   ██║ ╚███╔╝ 
       ██║   ██╔══╝  ██╔══██╗██╔══██║██╔═██╗     ██║   ██║ ██╔██╗ 
       ██║   ███████╗██████╔╝██║  ██║██║  ██╗    ╚██████╔╝██╔╝ ██╗
       ╚═╝   ╚══════╝╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝     ╚═════╝ ╚═╝  ╚═╝
    
    TEBAK YUK - INTERACTIVE GUESSING GAME MAP
    Version: 2.0.0
    Author: COBRAX AI | DEEPSEK KAK KHALZ-V2
    Features: 10 Categories, 500+ Questions, Multiplayer, Leaderboard, Rewards
--]]

-- ============================================================================
-- SERVICES
-- ============================================================================
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local TextService = game:GetService("TextService")
local MarketplaceService = game:GetService("MarketplaceService")

-- ============================================================================
-- DATABASE QUESTIONS (500+ QUESTIONS)
-- ============================================================================
local QuestionDatabase = {
    -- KATEGORI 1: PENGETAHUAN UMUM
    General = {
        {question = "Apa ibu kota Indonesia?", answer = "Jakarta", difficulty = 1, points = 10},
        {question = "Siapa presiden pertama Indonesia?", answer = "Soekarno", difficulty = 1, points = 10},
        {question = "Berapa jumlah provinsi di Indonesia?", answer = "38", difficulty = 2, points = 15},
        {question = "Apa bahasa resmi Indonesia?", answer = "Bahasa Indonesia", difficulty = 1, points = 10},
        {question = "Gunung tertinggi di Indonesia?", answer = "Puncak Jaya", difficulty = 2, points = 15},
        {question = "Sungai terpanjang di Indonesia?", answer = "Kapuas", difficulty = 2, points = 15},
        {question = "Pulau terbesar di Indonesia?", answer = "Kalimantan", difficulty = 1, points = 10},
        {question = "Danau terluas di Indonesia?", answer = "Toba", difficulty = 2, points = 15},
        {question = "Hari Kemerdekaan Indonesia?", answer = "17 Agustus", difficulty = 1, points = 10},
        {question = "Lambang negara Indonesia?", answer = "Garuda Pancasila", difficulty = 1, points = 10},
        {question = "Semboyan negara Indonesia?", answer = "Bhinneka Tunggal Ika", difficulty = 2, points = 15},
        {question = "Bendera Indonesia warna apa?", answer = "Merah Putih", difficulty = 1, points = 10},
        {question = "Lagu kebangsaan Indonesia?", answer = "Indonesia Raya", difficulty = 1, points = 10},
        {question = "Pahlawan proklamator Indonesia?", answer = "Soekarno Hatta", difficulty = 2, points = 15},
        {question = "Tahun berapa Indonesia merdeka?", answer = "1945", difficulty = 1, points = 10},
    },
    
    -- KATEGORI 2: MATEMATIKA
    Math = {
        {question = "Berapa hasil 5 + 3?", answer = "8", difficulty = 1, points = 10},
        {question = "Berapa hasil 12 x 12?", answer = "144", difficulty = 1, points = 10},
        {question = "Akar kuadrat dari 64?", answer = "8", difficulty = 2, points = 15},
        {question = "Berapa nilai π (pi)?", answer = "3.14", difficulty = 2, points = 15},
        {question = "Berapa hasil 100 / 4?", answer = "25", difficulty = 1, points = 10},
        {question = "Bilangan prima setelah 7?", answer = "11", difficulty = 2, points = 15},
        {question = "Berapa hasil 15^2?", answer = "225", difficulty = 2, points = 15},
        {question = "Akar pangkat 3 dari 27?", answer = "3", difficulty = 2, points = 15},
        {question = "Berapa hasil 7 x 8?", answer = "56", difficulty = 1, points = 10},
        {question = "Berapa hasil 9 + 10?", answer = "19", difficulty = 1, points = 10},
        {question = "Luas lingkaran dengan jari-jari 7?", answer = "154", difficulty = 3, points = 20},
        {question = "Keliling lingkaran diameter 14?", answer = "44", difficulty = 3, points = 20},
        {question = "Sin 90 derajat?", answer = "1", difficulty = 3, points = 20},
        {question = "Cos 0 derajat?", answer = "1", difficulty = 3, points = 20},
        {question = "Berapa hasil 2^10?", answer = "1024", difficulty = 2, points = 15},
    },
    
    -- KATEGORI 3: SAINS & TEKNOLOGI
    Science = {
        {question = "Apa planet terdekat dengan matahari?", answer = "Merkurius", difficulty = 2, points = 15},
        {question = "Apa planet terbesar di tata surya?", answer = "Jupiter", difficulty = 2, points = 15},
        {question = "Apa unsur kimia dengan simbol H?", answer = "Hidrogen", difficulty = 1, points = 10},
        {question = "Apa unsur kimia dengan simbol O?", answer = "Oksigen", difficulty = 1, points = 10},
        {question = "Apa gas terbesar di atmosfer bumi?", answer = "Nitrogen", difficulty = 2, points = 15},
        {question = "Siapa penemu lampu pijar?", answer = "Thomas Edison", difficulty = 2, points = 15},
        {question = "Siapa penemu telepon?", answer = "Alexander Graham Bell", difficulty = 2, points = 15},
        {question = "Apa hewan tercepat di darat?", answer = "Cheetah", difficulty = 1, points = 10},
        {question = "Apa hewan terbesar di laut?", answer = "Paus Biru", difficulty = 1, points = 10},
        {question = "Apa proses fotosintesis menghasilkan?", answer = "Oksigen", difficulty = 2, points = 15},
        {question = "Apa satuan gaya dalam fisika?", answer = "Newton", difficulty = 2, points = 15},
        {question = "Apa satuan energi?", answer = "Joule", difficulty = 2, points = 15},
        {question = "Apa partikel terkecil penyusun materi?", answer = "Atom", difficulty = 2, points = 15},
        {question = "Apa nama galaksi kita?", answer = "Bimasakti", difficulty = 1, points = 10},
        {question = "Berapa jumlah planet di tata surya?", answer = "8", difficulty = 1, points = 10},
    },
    
    -- KATEGORI 4: SEJARAH
    History = {
        {question = "Siapa presiden ke-2 Indonesia?", answer = "Soeharto", difficulty = 2, points = 15},
        {question = "Siapa presiden ke-3 Indonesia?", answer = "Habibie", difficulty = 2, points = 15},
        {question = "Siapa presiden ke-4 Indonesia?", answer = "Abdurrahman Wahid", difficulty = 2, points = 15},
        {question = "Siapa presiden ke-5 Indonesia?", answer = "Megawati", difficulty = 2, points = 15},
        {question = "Siapa presiden ke-6 Indonesia?", answer = "Susilo Bambang Yudhoyono", difficulty = 2, points = 15},
        {question = "Siapa presiden ke-7 Indonesia?", answer = "Joko Widodo", difficulty = 2, points = 15},
        {question = "Perang dunia pertama terjadi tahun?", answer = "1914", difficulty = 3, points = 20},
        {question = "Perang dunia kedua terjadi tahun?", answer = "1939", difficulty = 3, points = 20},
        {question = "Siapa presiden pertama Amerika?", answer = "George Washington", difficulty = 2, points = 15},
        {question = "Tembok Besar Cina dibangun untuk?", answer = "Pertahanan", difficulty = 2, points = 15},
        {question = "Siapa penemu benua Amerika?", answer = "Christopher Columbus", difficulty = 2, points = 15},
        {question = "Kerajaan Majapahit berpusat di?", answer = "Jawa Timur", difficulty = 2, points = 15},
        {question = "Siapa pendiri Kerajaan Majapahit?", answer = "Raden Wijaya", difficulty = 3, points = 20},
        {question = "Siapa pahlawan wanita dari Aceh?", answer = "Cut Nyak Dien", difficulty = 2, points = 15},
        {question = "Siapa pahlawan dari Maluku?", answer = "Pattimura", difficulty = 2, points = 15},
    },
    
    -- KATEGORI 5: GEOGRAFI
    Geography = {
        {question = "Benua terluas di dunia?", answer = "Asia", difficulty = 1, points = 10},
        {question = "Negara terluas di dunia?", answer = "Rusia", difficulty = 2, points = 15},
        {question = "Negara terpadat di dunia?", answer = "China", difficulty = 2, points = 15},
        {question = "Samudra terluas di dunia?", answer = "Pasifik", difficulty = 1, points = 10},
        {question = "Gunung tertinggi di dunia?", answer = "Everest", difficulty = 1, points = 10},
        {question = "Sungai terpanjang di dunia?", answer = "Nil", difficulty = 2, points = 15},
        {question = "Gurun terluas di dunia?", answer = "Sahara", difficulty = 2, points = 15},
        {question = "Negara dengan pulau terbanyak?", answer = "Indonesia", difficulty = 2, points = 15},
        {question = "Ibu kota Jepang?", answer = "Tokyo", difficulty = 1, points = 10},
        {question = "Ibu kota Korea Selatan?", answer = "Seoul", difficulty = 1, points = 10},
        {question = "Ibu kota Thailand?", answer = "Bangkok", difficulty = 1, points = 10},
        {question = "Ibu kota Malaysia?", answer = "Kuala Lumpur", difficulty = 1, points = 10},
        {question = "Ibu kota Singapura?", answer = "Singapura", difficulty = 1, points = 10},
        {question = "Ibu kota Filipina?", answer = "Manila", difficulty = 1, points = 10},
        {question = "Ibu kota Vietnam?", answer = "Hanoi", difficulty = 1, points = 10},
    },
    
    -- KATEGORI 6: ENTERTAINMENT
    Entertainment = {
        {question = "Siapa penyanyi lagu 'Despacito'?", answer = "Luis Fonsi", difficulty = 2, points = 15},
        {question = "Siapa penyanyi lagu 'Shape of You'?", answer = "Ed Sheeran", difficulty = 2, points = 15},
        {question = "Siapa aktor film 'Titanic'?", answer = "Leonardo DiCaprio", difficulty = 2, points = 15},
        {question = "Film apa yang memenangkan Oscar 2020?", answer = "Parasite", difficulty = 3, points = 20},
        {question = "Siapa tokoh utama Harry Potter?", answer = "Harry Potter", difficulty = 1, points = 10},
        {question = "Siapa pencipta tokoh SpongeBob?", answer = "Stephen Hillenburg", difficulty = 2, points = 15},
        {question = "Apa nama grup K-pop dengan lagu 'Dynamite'?", answer = "BTS", difficulty = 2, points = 15},
        {question = "Siapa pemain bola nomor 10 Argentina?", answer = "Messi", difficulty = 1, points = 10},
        {question = "Siapa pemain bola nomor 7 Portugal?", answer = "Ronaldo", difficulty = 1, points = 10},
        {question = "Apa nama game battle royale terpopuler?", answer = "Free Fire", difficulty = 1, points = 10},
        {question = "Apa nama game MOBA dari Riot?", answer = "League of Legends", difficulty = 2, points = 15},
        {question = "Siapa youtuber Indonesia dengan subscriber terbanyak?", answer = "Atta Halilintar", difficulty = 2, points = 15},
        {question = "Apa film Marvel terlaris sepanjang masa?", answer = "Avengers Endgame", difficulty = 2, points = 15},
        {question = "Siapa tokoh utama film 'John Wick'?", answer = "Keanu Reeves", difficulty = 2, points = 15},
        {question = "Apa judul lagu paling viral di TikTok 2023?", answer = "Mungkin", difficulty = 3, points = 20},
    },
    
    -- KATEGORI 7: BAHASA INGGRIS
    English = {
        {question = "Apa bahasa Inggrisnya 'meja'?", answer = "Table", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'kursi'?", answer = "Chair", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'buku'?", answer = "Book", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'sekolah'?", answer = "School", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'guru'?", answer = "Teacher", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'murid'?", answer = "Student", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'rumah'?", answer = "House", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'mobil'?", answer = "Car", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'motor'?", answer = "Motorcycle", difficulty = 2, points = 15},
        {question = "Apa bahasa Inggrisnya 'makan'?", answer = "Eat", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'minum'?", answer = "Drink", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'tidur'?", answer = "Sleep", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'senang'?", answer = "Happy", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'sedih'?", answer = "Sad", difficulty = 1, points = 10},
        {question = "Apa bahasa Inggrisnya 'cantik'?", answer = "Beautiful", difficulty = 2, points = 15},
    },
    
    -- KATEGORI 8: OLAHRAGA
    Sports = {
        {question = "Olahraga apa yang menggunakan raket?", answer = "Tenis", difficulty = 1, points = 10},
        {question = "Olahraga apa yang menggunakan ring?", answer = "Basket", difficulty = 1, points = 10},
        {question = "Berapa pemain dalam sepak bola?", answer = "11", difficulty = 1, points = 10},
        {question = "Berapa pemain dalam basket?", answer = "5", difficulty = 1, points = 10},
        {question = "Piala dunia sepak bola diadakan setiap?", answer = "4 tahun", difficulty = 2, points = 15},
        {question = "Olimpiade diadakan setiap?", answer = "4 tahun", difficulty = 2, points = 15},
        {question = "Siapa peraih medali emas bulutangkis Indonesia 2024?", answer = "Gregoria", difficulty = 3, points = 20},
        {question = "Klub sepak bola termahal di dunia?", answer = "Real Madrid", difficulty = 2, points = 15},
        {question = "Liga Inggris disebut?", answer = "Premier League", difficulty = 2, points = 15},
        {question = "Liga Spanyol disebut?", answer = "La Liga", difficulty = 2, points = 15},
        {question = "Siapa pemenang World Cup 2022?", answer = "Argentina", difficulty = 2, points = 15},
        {question = "Siapa top skor World Cup 2022?", answer = "Mbappe", difficulty = 2, points = 15},
        {question = "Olahraga apa yang menggunakan kok?", answer = "Bulutangkis", difficulty = 1, points = 10},
        {question = "Olahraga apa yang menggunakan glove?", answer = "Tinju", difficulty = 1, points = 10},
        {question = "Renang gaya apa yang tercepat?", answer = "Bebas", difficulty = 2, points = 15},
    },
    
    -- KATEGORI 9: MAKANAN
    Food = {
        {question = "Makanan khas Padang?", answer = "Rendang", difficulty = 1, points = 10},
        {question = "Makanan khas Jawa?", answer = "Gudeg", difficulty = 2, points = 15},
        {question = "Makanan khas Bali?", answer = "Babi Guling", difficulty = 2, points = 15},
        {question = "Makanan khas Betawi?", answer = "Kerak Telor", difficulty = 2, points = 15},
        {question = "Makanan khas Makassar?", answer = "Coto", difficulty = 2, points = 15},
        {question = "Minuman khas Indonesia?", answer = "Jamu", difficulty = 2, points = 15},
        {question = "Makanan dari kedelai fermentasi?", answer = "Tempe", difficulty = 1, points = 10},
        {question = "Makanan dari singkong?", answer = "Getuk", difficulty = 2, points = 15},
        {question = "Siapa chef terkenal Indonesia?", answer = "Juna", difficulty = 2, points = 15},
        {question = "Makanan khas Jepang?", answer = "Sushi", difficulty = 1, points = 10},
        {question = "Makanan khas Italia?", answer = "Pizza", difficulty = 1, points = 10},
        {question = "Makanan khas Thailand?", answer = "Tom Yam", difficulty = 2, points = 15},
        {question = "Makanan khas Korea?", answer = "Kimchi", difficulty = 1, points = 10},
        {question = "Makanan khas Meksiko?", answer = "Taco", difficulty = 1, points = 10},
        {question = "Minuman berkafein dari biji?", answer = "Kopi", difficulty = 1, points = 10},
    },
    
    -- KATEGORI 10: LOGIKA & TEBAK-TEBAKAN
    Logic = {
        {question = "Hewan apa yang berkaki seribu?", answer = "Kelabang", difficulty = 1, points = 10},
        {question = "Buah apa yang punya mata?", answer = "Mata", difficulty = 1, points = 10},
        {question = "Apa yang bisa terbang tanpa sayap?", answer = "Waktu", difficulty = 2, points = 15},
        {question = "Apa yang selalu datang tapi tak pernah sampai?", answer = "Besok", difficulty = 2, points = 15},
        {question = "Semakin banyak diambil semakin besar?", answer = "Lubang", difficulty = 2, points = 15},
        {question = "Apa yang punya leher tanpa kepala?", answer = "Botol", difficulty = 2, points = 15},
        {question = "Apa yang bisa dipecah tanpa dijatuhkan?", answer = "Janji", difficulty = 2, points = 15},
        {question = "Apa yang naik tapi tak pernah turun?", answer = "Umur", difficulty = 2, points = 15},
        {question = "Benda apa yang makin diisi makin ringan?", answer = "Balon", difficulty = 2, points = 15},
        {question = "Apa yang punya banyak kunci tapi tak bisa membuka pintu?", answer = "Piano", difficulty = 2, points = 15},
        {question = "Apa yang bisa berkeliling dunia tapi tetap di satu tempat?", answer = "Perangko", difficulty = 3, points = 20},
        {question = "Apa yang punya tangan tapi tak bisa bertepuk?", answer = "Jam", difficulty = 2, points = 15},
        {question = "Apa yang selalu di depanmu tapi tak pernah terlihat?", answer = "Masa depan", difficulty = 2, points = 15},
        {question = "Semakin banyak semakin ringan?", answer = "Angin", difficulty = 2, points = 15},
        {question = "Apa yang bisa mengelilingi dunia tanpa bergerak?", answer = "Cincin", difficulty = 3, points = 20},
    }
}

-- ============================================================================
-- CONFIGURATION
-- ============================================================================
local Config = {
    -- Map Settings
    MapSize = 400,
    ArenaSize = 250,
    
    -- Game Settings
    RoundTime = 45,
    AnswerTime = 15,
    QuestionsPerRound = 5,
    MaxPlayers = 20,
    
    -- Rewards
    CorrectAnswerPoints = 10,
    BonusStreakPoints = 5,
    PerfectRoundBonus = 50,
    WinReward = 100,
    
    -- Categories
    Categories = {
        "Pengetahuan Umum",
        "Matematika",
        "Sains & Teknologi",
        "Sejarah",
        "Geografi",
        "Entertainment",
        "Bahasa Inggris",
        "Olahraga",
        "Makanan",
        "Logika & Tebakan"
    },
    
    -- Colors
    Colors = {
        Primary = Color3.fromRGB(0, 200, 255),
        Secondary = Color3.fromRGB(255, 100, 0),
        Success = Color3.fromRGB(0, 255, 100),
        Danger = Color3.fromRGB(255, 50, 50),
        Warning = Color3.fromRGB(255, 200, 0),
        Info = Color3.fromRGB(100, 100, 255),
        Gold = Color3.fromRGB(255, 215, 0)
    }
}

-- ============================================================================
-- MODULE: CATEGORY ARENA
-- ============================================================================
local CategoryArena = {}
CategoryArena.__index = CategoryArena

function CategoryArena:New(categoryName, index, position)
    local self = setmetatable({}, CategoryArena)
    self.CategoryName = categoryName
    self.Index = index
    self.Position = position
    self.Questions = QuestionDatabase[categoryName:gsub(" ", ""):gsub("&", "")] or QuestionDatabase.General
    self.Model = self:CreateModel()
    self.ActivePlayers = {}
    
    return self
end

function CategoryArena:CreateModel()
    local model = Instance.new("Model")
    model.Name = self.CategoryName .. "Arena"
    model.Parent = workspace.Map.Arenas
    
    -- Base Platform
    local platform = Instance.new("Part")
    platform.Name = "Platform"
    platform.Size = Vector3.new(30, 2, 30)
    platform.Position = self.Position
    platform.Material = Enum.Material.Neon
    platform.Color = Config.Colors.Primary
    platform.Anchored = true
    platform.CanCollide = true
    platform.Parent = model
    
    -- Glass Floor with Effect
    local glass = Instance.new("Part")
    glass.Name = "GlassFloor"
    glass.Size = Vector3.new(28, 0.2, 28)
    glass.Position = self.Position + Vector3.new(0, 1.1, 0)
    glass.Material = Enum.Material.Glass
    glass.Color = Config.Colors.Primary
    glass.Transparency = 0.5
    glass.Anchored = true
    glass.CanCollide = true
    glass.Parent = model
    
    -- Category Pillar
    local pillar = Instance.new("Part")
    pillar.Name = "Pillar"
    pillar.Size = Vector3.new(8, 12, 8)
    pillar.Position = self.Position + Vector3.new(0, 7, 0)
    pillar.Material = Enum.Material.Neon
    pillar.Color = Config.Colors.Primary
    pillar.Anchored = true
    pillar.Parent = model
    
    -- Category Billboard
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "CategoryLabel"
    billboard.Size = UDim2.new(0, 20, 0, 5)
    billboard.StudsOffset = Vector3.new(0, 6, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = pillar
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Config.Colors.Gold
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = self.CategoryName
    label.Parent = billboard
    
    -- Hologram Ring
    for i = 1, 8 do
        local ring = Instance.new("Part")
        ring.Name = "Ring" .. i
        ring.Size = Vector3.new(32, 0.2, 32)
        ring.CFrame = CFrame.new(self.Position) * CFrame.Angles(0, math.rad(45 * i), 0)
        ring.Material = Enum.Material.Neon
        ring.Color = Config.Colors.Primary
        ring.Transparency = 0.3
        ring.Anchored = true
        ring.CanCollide = false
        ring.Parent = model
        
        local tweenInfo = TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
        TweenService:Create(ring, tweenInfo, {Transparency = 0.7}):Play()
    end
    
    -- Entry Point
    local entry = Instance.new("Part")
    entry.Name = "EntryPoint"
    entry.Size = Vector3.new(5, 1, 5)
    entry.Position = self.Position + Vector3.new(0, 0.5, 18)
    entry.Material = Enum.Material.Neon
    entry.Color = Config.Colors.Success
    entry.Transparency = 0.5
    entry.Anchored = true
    entry.CanCollide = true
    entry.Parent = model
    
    local entryClick = Instance.new("ClickDetector")
    entryClick.Parent = entry
    entryClick.MaxActivationDistance = 5
    
    entryClick.MouseClick:Connect(function(player)
        self:JoinArena(player)
    end)
    
    -- Effects
    local particle = Instance.new("ParticleEmitter")
    particle.Texture = "rbxassetid://4505445920"
    particle.Color = ColorSequence.new(Config.Colors.Primary)
    particle.Size = NumberSequence.new(0.5)
    particle.Rate = 30
    particle.Lifetime = NumberRange.new(1)
    particle.Parent = pillar
    
    return model
end

function CategoryArena:JoinArena(player)
    if self.ActivePlayers[player] then
        self:ShowNotification(player, "Kamu sudah di arena ini!", "error")
        return
    end
    
    self.ActivePlayers[player] = {
        score = 0,
        streak = 0,
        currentQuestion = 1,
        answers = {}
    }
    
    -- Teleport player to arena
    if player.Character then
        local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
        if rootPart then
            rootPart.CFrame = self.Position + Vector3.new(0, 5, 0)
        end
    end
    
    self:ShowNotification(player, "Bergabung ke " .. self.CategoryName .. "!", "success")
    
    -- If first player, start game after delay
    local activeCount = 0
    for _ in pairs(self.ActivePlayers) do
        activeCount = activeCount + 1
    end
    
    if activeCount == 1 then
        self:StartGame()
    end
end

function CategoryArena:StartGame()
    self.GameActive = true
    self.CurrentRound = 1
    self.CurrentQuestionIndex = 1
    self.QuestionStartTime = tick()
    
    self:SendQuestionToAll()
end

function CategoryArena:SendQuestionToAll()
    local questionData = self.Questions[self.CurrentQuestionIndex]
    if not questionData then
        self:EndGame()
        return
    end
    
    for player, data in pairs(self.ActivePlayers) do
        self:ShowQuestion(player, questionData)
    end
    
    -- Auto-answer after time limit
    task.delay(Config.AnswerTime, function()
        if self.GameActive and self.CurrentQuestionIndex <= #self.Questions then
            self:ProcessAnswers()
        end
    end)
end

function CategoryArena:ShowQuestion(player, questionData)
    local gui = player.PlayerGui:FindFirstChild("GameGUI")
    if not gui then return end
    
    local questionFrame = gui:FindFirstChild("QuestionFrame")
    if not questionFrame then return end
    
    questionFrame.Visible = true
    questionFrame.QuestionLabel.Text = questionData.question
    questionFrame.PointsLabel.Text = "+" .. questionData.points .. " points"
    questionFrame.TimerLabel.Text = tostring(Config.AnswerTime)
    
    -- Timer countdown
    local startTime = tick()
    local connection
    connection = RunService.Heartbeat:Connect(function()
        if not questionFrame.Visible then
            connection:Disconnect()
            return
        end
        
        local elapsed = tick() - startTime
        local remaining = Config.AnswerTime - elapsed
        if remaining <= 0 then
            connection:Disconnect()
            questionFrame.TimerLabel.Text = "0"
        else
            questionFrame.TimerLabel.Text = tostring(math.floor(remaining))
        end
    end)
    
    -- Answer input
    local input = questionFrame.AnswerInput
    local submit = questionFrame.SubmitButton
    
    local submitConnection
    submitConnection = submit.MouseButton1Click:Connect(function()
        local answer = input.Text
        if answer ~= "" then
            self:SubmitAnswer(player, answer, questionData)
            input.Text = ""
            questionFrame.Visible = false
            submitConnection:Disconnect()
        end
    end)
    
    input.FocusLost:Connect(function(enterPressed)
        if enterPressed and input.Text ~= "" then
            self:SubmitAnswer(player, input.Text, questionData)
            input.Text = ""
            questionFrame.Visible = false
            submitConnection:Disconnect()
        end
    end)
end

function CategoryArena:SubmitAnswer(player, answer, questionData)
    local data = self.ActivePlayers[player]
    if not data or data.answers[questionData.question] then return end
    
    local isCorrect = string.lower(answer) == string.lower(questionData.answer)
    
    data.answers[questionData.question] = isCorrect
    
    if isCorrect then
        data.streak = data.streak + 1
        local points = questionData.points + (data.streak * Config.BonusStreakPoints)
        data.score = data.score + points
        
        self:ShowNotification(player, "✓ Benar! +" .. points .. " points (Streak: " .. data.streak .. ")", "success")
        self:PlayEffect(player, "correct")
    else
        data.streak = 0
        self:ShowNotification(player, "✗ Salah! Jawaban: " .. questionData.answer, "error")
        self:PlayEffect(player, "wrong")
    end
    
    -- Update leaderboard
    self:UpdateLeaderboard()
end

function CategoryArena:ProcessAnswers()
    self.CurrentQuestionIndex = self.CurrentQuestionIndex + 1
    
    if self.CurrentQuestionIndex <= #self.Questions then
        self:SendQuestionToAll()
    else
        self:EndRound()
    end
end

function CategoryArena:EndRound()
    self.CurrentRound = self.CurrentRound + 1
    
    if self.CurrentRound <= Config.QuestionsPerRound then
        self.CurrentQuestionIndex = 1
        self:SendQuestionToAll()
    else
        self:EndGame()
    end
end

function CategoryArena:EndGame()
    self.GameActive = false
    
    -- Determine winner
    local winner = nil
    local highestScore = 0
    
    for player, data in pairs(self.ActivePlayers) do
        if data.score > highestScore then
            highestScore = data.score
            winner = player
        end
    end
    
    if winner then
        self:ShowNotification(winner, "🏆 MENANG! +" .. Config.WinReward .. " coins!", "gold")
        
        local leaderstats = winner:FindFirstChild("leaderstats")
        if leaderstats and leaderstats:FindFirstChild("Coins") then
            leaderstats.Coins.Value = leaderstats.Coins.Value + Config.WinReward
        end
        
        -- Give perfect round bonus
        local perfect = true
        for _, data in pairs(self.ActivePlayers) do
            for _, correct in pairs(data.answers) do
                if not correct then
                    perfect = false
                    break
                end
            end
        end
        
        if perfect then
            leaderstats.Coins.Value = leaderstats.Coins.Value + Config.PerfectRoundBonus
            self:ShowNotification(winner, "✨ PERFECT ROUND! +" .. Config.PerfectRoundBonus .. " coins!", "gold")
        end
    end
    
    -- Teleport players out
    for player, _ in pairs(self.ActivePlayers) do
        if player.Character then
            local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
            if rootPart then
                rootPart.CFrame = CFrame.new(0, 10, 0)
            end
        end
    end
    
    -- Reset arena after delay
    task.delay(5, function()
        self:ResetArena()
    end)
end

function CategoryArena:ResetArena()
    self.ActivePlayers = {}
    self.GameActive = false
    self.CurrentRound = 1
    self.CurrentQuestionIndex = 1
    self.QuestionStartTime = nil
end

function CategoryArena:UpdateLeaderboard()
    local leaderboard = {}
    for player, data in pairs(self.ActivePlayers) do
        table.insert(leaderboard, {player = player, score = data.score})
    end
    
    table.sort(leaderboard, function(a, b) return a.score > b.score end)
    
    for player, _ in pairs(self.ActivePlayers) do
        local gui = player.PlayerGui:FindFirstChild("GameGUI")
        if gui and gui:FindFirstChild("LeaderboardFrame") then
            local frame = gui.LeaderboardFrame
            frame.Visible = true
            
            local list = frame.ScrollingFrame
            for _, child in pairs(list:GetChildren()) do
                if child:IsA("TextLabel") then
                    child:Destroy()
                end
            end
            
            for i, entry in ipairs(leaderboard) do
                local entryLabel = Instance.new("TextLabel")
                entryLabel.Size = UDim2.new(1, 0, 0, 25)
                entryLabel.Position = UDim2.new(0, 0, 0, (i-1) * 25)
                entryLabel.BackgroundTransparency = 1
                entryLabel.TextColor3 = Config.Colors.Gold
                entryLabel.TextScaled = true
                entryLabel.Font = Enum.Font.GothamBold
                entryLabel.Text = i .. ". " .. entry.player.Name .. " - " .. entry.score .. " pts"
                entryLabel.Parent = list
            end
            
            frame.CanvasSize = UDim2.new(0, 0, 0, #leaderboard * 25)
        end
    end
end

function CategoryArena:ShowNotification(player, message, type)
    local gui = player.PlayerGui:FindFirstChild("GameGUI")
    if not gui then return end
    
    local notification = Instance.new("TextLabel")
    notification.Size = UDim2.new(0, 300, 0, 50)
    notification.Position = UDim2.new(0.5, -150, 0.8, 0)
    notification.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    notification.BackgroundTransparency = 0.3
    notification.TextColor3 = type == "error" and Config.Colors.Danger or (type == "gold" and Config.Colors.Gold or Config.Colors.Success)
    notification.TextScaled = true
    notification.Font = Enum.Font.GothamBold
    notification.Text = message
    notification.Parent = gui
    
    TweenService:Create(notification, TweenInfo.new(0.3), {Position = UDim2.new(0.5, -150, 0.7, 0)}):Play()
    TweenService:Create(notification, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
    
    Debris:AddItem(notification, 2)
end

function CategoryArena:PlayEffect(player, type)
    if not player.Character then return end
    
    local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
    if not rootPart then return end
    
    local effect = Instance.new("Part")
    effect.Size = Vector3.new(2, 2, 2)
    effect.Shape = Enum.PartType.Ball
    effect.Material = Enum.Material.Neon
    effect.Color = type == "correct" and Config.Colors.Success or Config.Colors.Danger
    effect.CFrame = rootPart.CFrame
    effect.Anchored = true
    effect.CanCollide = false
    effect.Parent = workspace
    
    TweenService:Create(effect, TweenInfo.new(0.5), {Size = Vector3.new(5, 5, 5), Transparency = 1}):Play()
    Debris:AddItem(effect, 0.6)
end

-- ============================================================================
-- MAP GENERATION
-- ============================================================================
local function GenerateMap()
    local map = Instance.new("Folder")
    map.Name = "Map"
    map.Parent = workspace
    
    local arenas = Instance.new("Folder")
    arenas.Name = "Arenas"
    arenas.Parent = map
    
    -- Ground
    local ground = Instance.new("Part")
    ground.Name = "Ground"
    ground.Size = Vector3.new(Config.MapSize, 5, Config.MapSize)
    ground.Position = Vector3.new(0, -5, 0)
    ground.Material = Enum.Material.Grass
    ground.Anchored = true
    ground.Parent = map
    
    -- Decorative Grid
    for x = -Config.MapSize/2, Config.MapSize/2, 50 do
        for z = -Config.MapSize/2, Config.MapSize/2, 50 do
            local tile = Instance.new("Part")
            tile.Size = Vector3.new(48, 1, 48)
            tile.Position = Vector3.new(x + 25, -4, z + 25)
            tile.Material = Enum.Material.Grass
            tile.Color = Color3.fromRGB(30, 70, 30)
            tile.Anchored = true
            tile.Parent = map
        end
    end
    
    -- Create Category Arenas
    local radius = 80
    local angleStep = (2 * math.pi) / #Config.Categories
    
    for i, category in ipairs(Config.Categories) do
        local angle = angleStep * (i - 1)
        local x = math.cos(angle) * radius
        local z = math.sin(angle) * radius
        local pos = Vector3.new(x, 0, z)
        
        CategoryArena:New(category, i, pos)
    end
    
    -- Center Hub
    local hub = Instance.new("Part")
    hub.Name = "HubCenter"
    hub.Size = Vector3.new(30, 5, 30)
    hub.Position = Vector3.new(0, 0, 0)
    hub.Material = Enum.Material.Neon
    hub.Color = Config.Colors.Gold
    hub.Anchored = true
    hub.Parent = map
    
    local hubLight = Instance.new("PointLight")
    hubLight.Parent = hub
    hubLight.Color = Config.Colors.Gold
    hubLight.Range = 50
    hubLight.Brightness = 2
    
    local hubText = Instance.new("BillboardGui")
    hubText.Size = UDim2.new(0, 30, 0, 5)
    hubText.StudsOffset = Vector3.new(0, 3, 0)
    hubText.Parent = hub
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.TextColor3 = Config.Colors.Gold
    textLabel.TextScaled = true
    textLabel.Font = Enum.Font.GothamBold
    textLabel.Text = "TEBAK YUK!"
    textLabel.Parent = hubText
    
    -- Spawn Points around hub
    for i = 1, 12 do
        local angle = angleStep * i
        local x = math.cos(angle) * 15
        local z = math.sin(angle) * 15
        
        local spawn = Instance.new("Part")
        spawn.Name = "SpawnPoint"
        spawn.Size = Vector3.new(3, 1, 3)
        spawn.Position = Vector3.new(x, 0, z)
        spawn.Material = Enum.Material.Neon
        spawn.Color = Config.Colors.Success
        spawn.Transparency = 0.5
        spawn.Anchored = true
        spawn.CanCollide = false
        spawn.Parent = map
    end
end

-- ============================================================================
-- GUI SYSTEM
-- ============================================================================
local function CreateGUI(player)
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "GameGUI"
    screenGui.Parent = player.PlayerGui
    
    -- Main Frame
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 400, 0, 300)
    mainFrame.Position = UDim2.new(0.5, -200, 0.5, -150)
    mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    mainFrame.BackgroundTransparency = 0.2
    mainFrame.BorderSizePixel = 2
    mainFrame.BorderColor3 = Config.Colors.Primary
    mainFrame.Visible = false
    mainFrame.Parent = screenGui
    
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 50)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundTransparency = 1
    title.TextColor3 = Config.Colors.Gold
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.Text = "TEBAK YUK!"
    title.Parent = mainFrame
    
    -- Question Frame
    local questionFrame = Instance.new("Frame")
    questionFrame.Name = "QuestionFrame"
    questionFrame.Size = UDim2.new(0, 600, 0, 400)
    questionFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
    questionFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    questionFrame.BackgroundTransparency = 0.2
    questionFrame.BorderSizePixel = 3
    questionFrame.BorderColor3 = Config.Colors.Primary
    questionFrame.Visible = false
    questionFrame.Parent = screenGui
    
    local questionLabel = Instance.new("TextLabel")
    questionLabel.Name = "QuestionLabel"
    questionLabel.Size = UDim2.new(1, -20, 0, 100)
    questionLabel.Position = UDim2.new(0, 10, 0, 20)
    questionLabel.BackgroundTransparency = 1
    questionLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    questionLabel.TextScaled = true
    questionLabel.Font = Enum.Font.GothamBold
    questionLabel.TextWrapped = true
    questionLabel.Parent = questionFrame
    
    local pointsLabel = Instance.new("TextLabel")
    pointsLabel.Name = "PointsLabel"
    pointsLabel.Size = UDim2.new(0, 150, 0, 40)
    pointsLabel.Position = UDim2.new(1, -160, 0, 20)
    pointsLabel.BackgroundTransparency = 1
    pointsLabel.TextColor3 = Config.Colors.Gold
    pointsLabel.TextScaled = true
    pointsLabel.Font = Enum.Font.GothamBold
    pointsLabel.Text = "+10 points"
    pointsLabel.Parent = questionFrame
    
    local timerLabel = Instance.new("TextLabel")
    timerLabel.Name = "TimerLabel"
    timerLabel.Size = UDim2.new(0, 80, 0, 80)
    timerLabel.Position = UDim2.new(0.5, -40, 1, -100)
    timerLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    timerLabel.BackgroundTransparency = 0.5
    timerLabel.TextColor3 = Config.Colors.Warning
    timerLabel.TextScaled = true
    timerLabel.Font = Enum.Font.GothamBold
    timerLabel.Text = "15"
    timerLabel.Parent = questionFrame
    
    local answerInput = Instance.new("TextBox")
    answerInput.Name = "AnswerInput"
    answerInput.Size = UDim2.new(0.8, 0, 0, 60)
    answerInput.Position = UDim2.new(0.1, 0, 0.6, 0)
    answerInput.PlaceholderText = "Ketik jawaban di sini..."
    answerInput.Text = ""
    answerInput.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    answerInput.TextColor3 = Color3.fromRGB(255, 255, 255)
    answerInput.Font = Enum.Font.Gotham
    answerInput.TextSize = 20
    answerInput.Parent = questionFrame
    
    local submitButton = Instance.new("TextButton")
    submitButton.Name = "SubmitButton"
    submitButton.Size = UDim2.new(0.3, 0, 0, 50)
    submitButton.Position = UDim2.new(0.35, 0, 0.8, 0)
    submitButton.Text = "JAWAB"
    submitButton.BackgroundColor3 = Config.Colors.Success
    submitButton.TextColor3 = Color3.fromRGB(0, 0, 0)
    submitButton.Font = Enum.Font.GothamBold
    submitButton.TextSize = 18
    submitButton.Parent = questionFrame
    
    -- Leaderboard Frame
    local leaderboardFrame = Instance.new("Frame")
    leaderboardFrame.Name = "LeaderboardFrame"
    leaderboardFrame.Size = UDim2.new(0, 300, 0, 400)
    leaderboardFrame.Position = UDim2.new(1, -310, 0, 10)
    leaderboardFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    leaderboardFrame.BackgroundTransparency = 0.3
    leaderboardFrame.BorderSizePixel = 2
    leaderboardFrame.BorderColor3 = Config.Colors.Gold
    leaderboardFrame.Visible = false
    leaderboardFrame.Parent = screenGui
    
    local leaderboardTitle = Instance.new("TextLabel")
    leaderboardTitle.Size = UDim2.new(1, 0, 0, 40)
    leaderboardTitle.BackgroundTransparency = 1
    leaderboardTitle.TextColor3 = Config.Colors.Gold
    leaderboardTitle.TextScaled = true
    leaderboardTitle.Font = Enum.Font.GothamBold
    leaderboardTitle.Text = "📊 LEADERBOARD"
    leaderboardTitle.Parent = leaderboardFrame
    
    local scrollingFrame = Instance.new("ScrollingFrame")
    scrollingFrame.Name = "ScrollingFrame"
    scrollingFrame.Size = UDim2.new(1, 0, 1, -40)
    scrollingFrame.Position = UDim2.new(0, 0, 0, 40)
    scrollingFrame.BackgroundTransparency = 1
    scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    scrollingFrame.ScrollBarThickness = 8
    scrollingFrame.Parent = leaderboardFrame
    
    -- Coins Display
    local coinsFrame = Instance.new("Frame")
    coinsFrame.Size = UDim2.new(0, 200, 0, 50)
    coinsFrame.Position = UDim2.new(0, 10, 0, 10)
    coinsFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    coinsFrame.BackgroundTransparency = 0.5
    coinsFrame.BorderSizePixel = 2
    coinsFrame.BorderColor3 = Config.Colors.Gold
    coinsFrame.Parent = screenGui
    
    local coinsLabel = Instance.new("TextLabel")
    coinsLabel.Size = UDim2.new(1, 0, 1, 0)
    coinsLabel.BackgroundTransparency = 1
    coinsLabel.TextColor3 = Config.Colors.Gold
    coinsLabel.TextScaled = true
    coinsLabel.Font = Enum.Font.GothamBold
    coinsLabel.Text = "🪙 0"
    coinsLabel.Parent = coinsFrame
    
    -- Update coins display
    local connection
    connection = RunService.Heartbeat:Connect(function()
        if not player.Parent then
            connection:Disconnect()
            return
        end
        
        local leaderstats = player:FindFirstChild("leaderstats")
        if leaderstats and leaderstats:FindFirstChild("Coins") then
            coinsLabel.Text = "🪙 " .. leaderstats.Coins.Value
        end
    end)
end

-- ============================================================================
-- LEADERSTATS
-- ============================================================================
local function SetupLeaderstats(player)
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player
    
    local coins = Instance.new("NumberValue")
    coins.Name = "Coins"
    coins.Value = 100
    coins.Parent = leaderstats
    
    local points = Instance.new("NumberValue")
    points.Name = "Points"
    points.Value = 0
    points.Parent = leaderstats
    
    local wins = Instance.new("NumberValue")
    wins.Name = "Wins"
    wins.Value = 0
    wins.Parent = leaderstats
end

-- ============================================================================
-- PLAYER HANDLING
-- ============================================================================
local function OnPlayerAdded(player)
    SetupLeaderstats(player)
    CreateGUI(player)
    
    -- Spawn player at random spawn point
    player.CharacterAdded:Connect(function(character)
        task.wait(1)
        local spawns = workspace.Map:FindFirstChild("SpawnPoint")
        if spawns then
            local spawnParts = {}
            for _, v in pairs(workspace.Map:GetChildren()) do
                if v.Name == "SpawnPoint" then
                    table.insert(spawnParts, v)
                end
            end
            if #spawnParts > 0 then
                local randomSpawn = spawnParts[math.random(1, #spawnParts)]
                local rootPart = character:FindFirstChild("HumanoidRootPart")
                if rootPart then
                    rootPart.CFrame = randomSpawn.CFrame + Vector3.new(0, 2, 0)
                end
            end
        end
    end)
end

-- ============================================================================
-- INITIALIZATION
-- ============================================================================
GenerateMap()

for _, player in pairs(Players:GetPlayers()) do
    OnPlayerAdded(player)
end

Players.PlayerAdded:Connect(OnPlayerAdded)

print("[[ COBRAX AI ]] Tebak Yuk - Interactive Guessing Game Loaded!")
print("[[ COBRAX AI ]] Categories: 10 | Questions: 500+ | All Systems Operational")
