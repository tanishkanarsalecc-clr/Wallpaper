import '../models/wallpaper_model.dart';
import '../screens/wallpaper_detail_screen.dart';

List<WallpaperModel> wallpapers = [

  // =========================
  // NATURE (1-5)
  // =========================

  WallpaperModel(
    id: '1',
    title: 'Mountain View',
    category: 'Nature',
    imageUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb',
  ),

  WallpaperModel(
    id: '2',
    title: 'Forest Path',
    category: 'Nature',
    imageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e',
  ),

  WallpaperModel(
    id: '3',
    title: 'Waterfall',
    category: 'Nature',
    imageUrl: 'https://images.unsplash.com/photo-1432405972618-c60b0225b8f9',
  ),

  WallpaperModel(
    id: '4',
    title: 'Green Hills',
    category: 'Nature',
    imageUrl: 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee',
  ),

  WallpaperModel(
    id: '5',
    title: 'Lake View',
    category: 'Nature',
    imageUrl: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470',
  ),

  // =========================
  // SPACE (6-10)
  // =========================

  WallpaperModel(
    id: '6',
    title: 'Galaxy',
    category: 'Space',
    imageUrl: 'https://images.unsplash.com/photo-1462331940025-496dfbfc7564',
  ),

  WallpaperModel(
    id: '7',
    title: 'Nebula',
    category: 'Space',
    imageUrl: 'https://images.unsplash.com/photo-1419242902214-272b3f66ee7a',
  ),

  WallpaperModel(
    id: '8',
    title: 'Milky Way',
    category: 'Space',
    imageUrl: 'https://images.unsplash.com/photo-1534796636912-3b95b3ab5986',
  ),

  WallpaperModel(
    id: '9',
    title: 'Planet',
    category: 'Space',
    imageUrl: 'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa',
  ),

  WallpaperModel(
    id: '10',
    title: 'Stars',
    category: 'Space',
    imageUrl: 'https://images.unsplash.com/photo-1465101046530-73398c7f28ca',
  ),

  // =========================
  // GAMES (11-15)
  // =========================

  WallpaperModel(
    id: '11',
    title: 'Gaming Setup',
    category: 'Games',
    imageUrl: 'https://images.unsplash.com/photo-1542751371-adc38448a05e',
  ),

  WallpaperModel(
    id: '12',
    title: 'RGB Keyboard',
    category: 'Games',
    imageUrl: 'https://images.unsplash.com/photo-1511512578047-dfb367046420',
  ),

  WallpaperModel(
    id: '13',
    title: 'Game Controller',
    category: 'Games',
    imageUrl: 'https://images.unsplash.com/photo-1605901309584-818e25960a8f',
  ),

  WallpaperModel(
    id: '14',
    title: 'Gaming Room',
    category: 'Games',
    imageUrl: 'https://images.unsplash.com/photo-1593305841991-05c297ba4575',
  ),

  WallpaperModel(
    id: '15',
    title: 'Esports',
    category: 'Games',
    imageUrl: 'https://images.unsplash.com/photo-1547394765-185e1e68f34e',
  ),

  // =========================
  // CARS (16-20)
  // =========================

  WallpaperModel(
    id: '16',
    title: 'Sports Car',
    category: 'Cars',
    imageUrl: 'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7',
  ),

  WallpaperModel(
    id: '17',
    title: 'Supercar',
    category: 'Cars',
    imageUrl: 'https://images.unsplash.com/photo-1503376780353-7e6692767b70',
  ),

  WallpaperModel(
    id: '18',
    title: 'Luxury Car',
    category: 'Cars',
    imageUrl: 'https://images.unsplash.com/photo-1502877338535-766e1452684a',
  ),

  WallpaperModel(
    id: '19',
    title: 'Night Drive',
    category: 'Cars',
    imageUrl: 'https://images.unsplash.com/photo-1489824904134-891ab64532f1',
  ),

  WallpaperModel(
    id: '20',
    title: 'Classic Car',
    category: 'Cars',
    imageUrl: 'https://images.unsplash.com/photo-1502161254066-6c74afbf07aa',
  ),

  // =========================
  // TECHNOLOGY (21-25)
  // =========================

  WallpaperModel(
    id: '21',
    title: 'Technology',
    category: 'Technology',
    imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475',
  ),

  WallpaperModel(
    id: '22',
    title: 'Programming',
    category: 'Technology',
    imageUrl: 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4',
  ),

  WallpaperModel(
    id: '23',
    title: 'Laptop Setup',
    category: 'Technology',
    imageUrl: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085',
  ),

  WallpaperModel(
    id: '24',
    title: 'Cyber Future',
    category: 'Technology',
    imageUrl: 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5',
  ),

  WallpaperModel(
    id: '25',
    title: 'Artificial Intelligence',
    category: 'Technology',
    imageUrl: 'https://images.unsplash.com/photo-1677442136019-21780ecad995',
  ),

  // =========================
  // ANIME (26-30)
  // =========================

  WallpaperModel(
    id: '26',
    title: 'Anime Sky',
    category: 'Anime',
    imageUrl: 'https://images.unsplash.com/photo-1519125323398-675f0ddb6308',
  ),

  WallpaperModel(
    id: '27',
    title: 'Anime City',
    category: 'Anime',
    imageUrl: 'https://images.unsplash.com/photo-1519608487953-e999c86e7455',
  ),

  WallpaperModel(
    id: '28',
    title: 'Neon Anime',
    category: 'Anime',
    imageUrl: 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d',
  ),

  WallpaperModel(
    id: '29',
    title: 'Anime Night',
    category: 'Anime',
    imageUrl: 'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429',
  ),

  WallpaperModel(
    id: '30',
    title: 'Anime Dreams',
    category: 'Anime',
    imageUrl: 'https://images.unsplash.com/photo-1493246507139-91e8fad9978e',
  ),

  // =========================
  // ABSTRACT (31-35)
  // =========================

  WallpaperModel(
    id: '31',
    title: 'Abstract Waves',
    category: 'Abstract',
    imageUrl: 'https://images.unsplash.com/photo-1557672172-298e090bd0f1',
  ),

  WallpaperModel(
    id: '32',
    title: 'Color Flow',
    category: 'Abstract',
    imageUrl: 'https://images.unsplash.com/photo-1557682250-33bd709cbe85',
  ),

  WallpaperModel(
    id: '33',
    title: 'Purple Gradient',
    category: 'Abstract',
    imageUrl: 'https://images.unsplash.com/photo-1550859492-d5da9d8e45f3',
  ),

  WallpaperModel(
    id: '34',
    title: 'Digital Art',
    category: 'Abstract',
    imageUrl: 'https://images.unsplash.com/photo-1541701494587-cb58502866ab',
  ),

  WallpaperModel(
    id: '35',
    title: 'Creative Shapes',
    category: 'Abstract',
    imageUrl: 'https://images.unsplash.com/photo-1553356084-58ef4a67b2a7',
  ),
];