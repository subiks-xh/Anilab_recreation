import '../models/anime.dart';

class AnimeData {
  static const List<Anime> featuredAnime = [
    Anime(
      id: '1',
      title: 'Jack-of-All-Trades, Party of...',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/1015/138006l.jpg',
      genre: 'Action, Adventure, Fantasy',
      rating: 'PG-13',
      status: 'Ongoing',
      isHD: true,
      description: 'A thrilling adventure of a versatile protagonist who can master any skill.',
    ),
    Anime(
      id: '2',
      title: 'Dragon Quest: The Adventure of Dai',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/1728/108005l.jpg',
      genre: 'Adventure, Fantasy',
      rating: 'PG',
      status: 'Ongoing',
      isHD: true,
      description: 'Epic quest with magical creatures and legendary heroes.',
    ),
    Anime(
      id: '3',
      title: 'Jujutsu Kaisen',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/1171/109222l.jpg',
      genre: 'Action, Supernatural',
      rating: 'PG-13',
      status: 'Completed',
      isHD: true,
      description: 'Warriors with mystical powers fighting against darkness.',
    ),
  ];

  static const List<Anime> topAiring = [
    Anime(
      id: '4',
      title: 'One Piece',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/6/73245l.jpg',
      genre: 'Adventure, Comedy',
      rating: 'PG-13',
      status: 'Ongoing',
      isHD: true,
    ),
    Anime(
      id: '5',
      title: '勇者闇の処刑人',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/1506/140436l.jpg',
      genre: 'Action, Drama',
      rating: 'HD',
      status: 'Ongoing',
      isHD: true,
    ),
    Anime(
      id: '6',
      title: 'Chainsaw Man',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/1806/126216l.jpg',
      genre: 'Action, Supernatural',
      rating: 'R',
      status: 'Ongoing',
      isHD: true,
    ),
    Anime(
      id: '7',
      title: 'Attack on Titan',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/10/47347l.jpg',
      genre: 'Action, Drama',
      rating: 'PG-13',
      status: 'Completed',
      isHD: true,
    ),
    Anime(
      id: '8',
      title: 'Demon Slayer',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/1286/99889l.jpg',
      genre: 'Action, Historical',
      rating: 'PG-13',
      status: 'Ongoing',
      isHD: true,
    ),
  ];

  static const List<Anime> newEpisodes = [
    Anime(
      id: '9',
      title: 'My Hero Academia',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/10/78745l.jpg',
      genre: 'Action, School',
      rating: 'PG-13',
      status: 'New Episode',
      isHD: true,
    ),
    Anime(
      id: '10',
      title: 'Tokyo Ghoul',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/5/64449l.jpg',
      genre: 'Action, Horror',
      rating: 'R',
      status: 'New Episode',
      isHD: true,
    ),
    Anime(
      id: '11',
      title: 'Naruto',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/13/17405l.jpg',
      genre: 'Action, Adventure',
      rating: 'PG-13',
      status: 'New Episode',
      isHD: true,
    ),
    Anime(
      id: '12',
      title: 'Death Note',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/9/9453l.jpg',
      genre: 'Psychological, Thriller',
      rating: 'PG-13',
      status: 'New Episode',
      isHD: false,
    ),
  ];

  static const List<Anime> continueWatching = [
    Anime(
      id: '4',
      title: 'One Piece',
      imageUrl: 'https://cdn.myanimelist.net/images/anime/6/73245l.jpg',
      genre: 'Adventure, Comedy',
      rating: 'PG-13',
      status: 'Continue',
      isHD: true,
    ),
  ];
}