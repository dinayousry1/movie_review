import '../models/cast_member_model.dart';
import '../models/movie_model.dart';

/// Starter catalog written to Firestore the first time the app runs.
abstract final class MovieSeedData {
  static const _image = 'https://image.tmdb.org/t/p/w500';

  static const movies = <MovieModel>[
    MovieModel(
      id: 'inception',
      title: 'Inception',
      overview:
          'A skilled thief who steals secrets from deep inside the dreams of his targets is offered a '
          'chance at redemption: instead of stealing an idea, he must plant one. His team dives '
          'through layers of dreams where every level is more unstable than the last.',
      posterUrl: '$_image/9gk7adHYeDvHkCSEqAvQNLV5Uge.jpg',
      genres: ['Action', 'Sci-Fi', 'Thriller'],
      releaseYear: 2010,
      durationMinutes: 148,
      rating: 8.4,
      popularity: 92,
      isTrending: true,
      cast: [
        CastMemberModel(name: 'Leonardo DiCaprio', character: 'Dom Cobb'),
        CastMemberModel(name: 'Joseph Gordon-Levitt', character: 'Arthur'),
        CastMemberModel(name: 'Elliot Page', character: 'Ariadne'),
        CastMemberModel(name: 'Tom Hardy', character: 'Eames'),
      ],
    ),
    MovieModel(
      id: 'the-dark-knight',
      title: 'The Dark Knight',
      overview:
          'Batman, Lieutenant Gordon and District Attorney Harvey Dent set out to dismantle organized '
          'crime in Gotham, until a chaotic criminal mastermind known as the Joker pushes the city '
          'and its protector to their breaking point.',
      posterUrl: '$_image/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
      genres: ['Action', 'Crime', 'Drama'],
      releaseYear: 2008,
      durationMinutes: 152,
      rating: 8.5,
      popularity: 95,
      cast: [
        CastMemberModel(name: 'Christian Bale', character: 'Bruce Wayne'),
        CastMemberModel(name: 'Heath Ledger', character: 'Joker'),
        CastMemberModel(name: 'Aaron Eckhart', character: 'Harvey Dent'),
        CastMemberModel(name: 'Gary Oldman', character: 'James Gordon'),
      ],
    ),
    MovieModel(
      id: 'interstellar',
      title: 'Interstellar',
      overview:
          'With Earth slowly becoming uninhabitable, a former pilot leaves his family behind to join '
          'a mission through a wormhole, searching for a new home for humanity while time itself '
          'works against him.',
      posterUrl: '$_image/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
      genres: ['Adventure', 'Drama', 'Sci-Fi'],
      releaseYear: 2014,
      durationMinutes: 169,
      rating: 8.4,
      popularity: 90,
      isTrending: true,
      cast: [
        CastMemberModel(name: 'Matthew McConaughey', character: 'Cooper'),
        CastMemberModel(name: 'Anne Hathaway', character: 'Brand'),
        CastMemberModel(name: 'Jessica Chastain', character: 'Murph'),
        CastMemberModel(name: 'Michael Caine', character: 'Professor Brand'),
      ],
    ),
    MovieModel(
      id: 'dune-part-two',
      title: 'Dune: Part Two',
      overview:
          'Paul Atreides unites with Chani and the Fremen while seeking revenge against those who '
          'destroyed his family, and must choose between the woman he loves and the fate of the '
          'known universe.',
      posterUrl: '$_image/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
      genres: ['Adventure', 'Sci-Fi'],
      releaseYear: 2024,
      durationMinutes: 166,
      rating: 8.2,
      popularity: 98,
      isTrending: true,
      cast: [
        CastMemberModel(name: 'Timothée Chalamet', character: 'Paul Atreides'),
        CastMemberModel(name: 'Zendaya', character: 'Chani'),
        CastMemberModel(name: 'Rebecca Ferguson', character: 'Lady Jessica'),
        CastMemberModel(name: 'Austin Butler', character: 'Feyd-Rautha'),
      ],
    ),
    MovieModel(
      id: 'oppenheimer',
      title: 'Oppenheimer',
      overview:
          'The story of physicist J. Robert Oppenheimer, who led the project that built the first '
          'atomic bomb, and of the moral weight and political fallout that followed him afterwards.',
      posterUrl: '$_image/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg',
      genres: ['Drama', 'History'],
      releaseYear: 2023,
      durationMinutes: 180,
      rating: 8.1,
      popularity: 94,
      isTrending: true,
      cast: [
        CastMemberModel(name: 'Cillian Murphy', character: 'J. Robert Oppenheimer'),
        CastMemberModel(name: 'Emily Blunt', character: 'Kitty Oppenheimer'),
        CastMemberModel(name: 'Matt Damon', character: 'Leslie Groves'),
        CastMemberModel(name: 'Robert Downey Jr.', character: 'Lewis Strauss'),
      ],
    ),
    MovieModel(
      id: 'parasite',
      title: 'Parasite',
      overview:
          'A struggling family schemes its way into working for a wealthy household, one job at a '
          'time, until a hidden secret in the house turns their clever plan into something far darker.',
      posterUrl: '$_image/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg',
      genres: ['Comedy', 'Drama', 'Thriller'],
      releaseYear: 2019,
      durationMinutes: 133,
      rating: 8.5,
      popularity: 84,
      cast: [
        CastMemberModel(name: 'Song Kang-ho', character: 'Kim Ki-taek'),
        CastMemberModel(name: 'Lee Sun-kyun', character: 'Park Dong-ik'),
        CastMemberModel(name: 'Cho Yeo-jeong', character: 'Choi Yeon-gyo'),
        CastMemberModel(name: 'Choi Woo-shik', character: 'Kim Ki-woo'),
      ],
    ),
    MovieModel(
      id: 'the-shawshank-redemption',
      title: 'The Shawshank Redemption',
      overview:
          'Sentenced to life for a crime he insists he did not commit, a banker forms an unlikely '
          'friendship inside prison and quietly holds on to hope over the decades that follow.',
      posterUrl: '$_image/q6y0Go1tsGEsmtFryDOJo3dEmqu.jpg',
      genres: ['Crime', 'Drama'],
      releaseYear: 1994,
      durationMinutes: 142,
      rating: 8.7,
      popularity: 88,
      cast: [
        CastMemberModel(name: 'Tim Robbins', character: 'Andy Dufresne'),
        CastMemberModel(name: 'Morgan Freeman', character: "Ellis 'Red' Redding"),
        CastMemberModel(name: 'Bob Gunton', character: 'Warden Norton'),
      ],
    ),
    MovieModel(
      id: 'the-godfather',
      title: 'The Godfather',
      overview:
          'The aging head of a powerful crime family prepares to hand over his empire, and his '
          'reluctant youngest son is slowly drawn into the violent world he once wanted to avoid.',
      posterUrl: '$_image/3bhkrj58Vtu7enYsRolD1fZdja1.jpg',
      genres: ['Crime', 'Drama'],
      releaseYear: 1972,
      durationMinutes: 175,
      rating: 8.7,
      popularity: 86,
      cast: [
        CastMemberModel(name: 'Marlon Brando', character: 'Vito Corleone'),
        CastMemberModel(name: 'Al Pacino', character: 'Michael Corleone'),
        CastMemberModel(name: 'James Caan', character: 'Sonny Corleone'),
        CastMemberModel(name: 'Diane Keaton', character: 'Kay Adams'),
      ],
    ),
    MovieModel(
      id: 'pulp-fiction',
      title: 'Pulp Fiction',
      overview:
          'Two hitmen, a boxer, a gangster and his wife cross paths in a series of interlocking '
          'stories told out of order across one wild stretch of Los Angeles life.',
      posterUrl: '$_image/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg',
      genres: ['Crime', 'Thriller'],
      releaseYear: 1994,
      durationMinutes: 154,
      rating: 8.5,
      popularity: 80,
      cast: [
        CastMemberModel(name: 'John Travolta', character: 'Vincent Vega'),
        CastMemberModel(name: 'Samuel L. Jackson', character: 'Jules Winnfield'),
        CastMemberModel(name: 'Uma Thurman', character: 'Mia Wallace'),
        CastMemberModel(name: 'Bruce Willis', character: 'Butch Coolidge'),
      ],
    ),
    MovieModel(
      id: 'the-matrix',
      title: 'The Matrix',
      overview:
          'A computer hacker learns that the world around him is a simulation built by machines, '
          'and joins a small band of rebels fighting to free humanity from it.',
      posterUrl: '$_image/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg',
      genres: ['Action', 'Sci-Fi'],
      releaseYear: 1999,
      durationMinutes: 136,
      rating: 8.2,
      popularity: 82,
      cast: [
        CastMemberModel(name: 'Keanu Reeves', character: 'Neo'),
        CastMemberModel(name: 'Laurence Fishburne', character: 'Morpheus'),
        CastMemberModel(name: 'Carrie-Anne Moss', character: 'Trinity'),
        CastMemberModel(name: 'Hugo Weaving', character: 'Agent Smith'),
      ],
    ),
    MovieModel(
      id: 'spirited-away',
      title: 'Spirited Away',
      overview:
          'A young girl wanders into a world of spirits and must work in a magical bathhouse to free '
          'herself and her parents, who have been transformed by a powerful witch.',
      posterUrl: '$_image/39wmItIWsg5sZMyRUHLkWBcuVCM.jpg',
      genres: ['Animation', 'Family', 'Fantasy'],
      releaseYear: 2001,
      durationMinutes: 125,
      rating: 8.5,
      popularity: 78,
      cast: [
        CastMemberModel(name: 'Rumi Hiiragi', character: 'Chihiro (voice)'),
        CastMemberModel(name: 'Miyu Irino', character: 'Haku (voice)'),
        CastMemberModel(name: 'Mari Natsuki', character: 'Yubaba (voice)'),
      ],
    ),
    MovieModel(
      id: 'avengers-endgame',
      title: 'Avengers: Endgame',
      overview:
          'After a devastating loss, the remaining Avengers regroup for one final mission to undo the '
          'damage done to the universe, whatever the personal cost.',
      posterUrl: '$_image/or06FN3Dka5tukK1e9sl16pB3iy.jpg',
      genres: ['Action', 'Adventure', 'Sci-Fi'],
      releaseYear: 2019,
      durationMinutes: 181,
      rating: 8.3,
      popularity: 91,
      isTrending: true,
      cast: [
        CastMemberModel(name: 'Robert Downey Jr.', character: 'Tony Stark'),
        CastMemberModel(name: 'Chris Evans', character: 'Steve Rogers'),
        CastMemberModel(name: 'Scarlett Johansson', character: 'Natasha Romanoff'),
        CastMemberModel(name: 'Mark Ruffalo', character: 'Bruce Banner'),
      ],
    ),
    MovieModel(
      id: 'joker',
      title: 'Joker',
      overview:
          'A failed comedian who is ignored and mistreated by society begins a slow descent into '
          'madness, becoming an unlikely symbol of chaos in Gotham City.',
      posterUrl: '$_image/udDclJoHjfjb8Ekgsd4FDteOkCU.jpg',
      genres: ['Crime', 'Drama', 'Thriller'],
      releaseYear: 2019,
      durationMinutes: 122,
      rating: 8.2,
      popularity: 83,
      cast: [
        CastMemberModel(name: 'Joaquin Phoenix', character: 'Arthur Fleck'),
        CastMemberModel(name: 'Robert De Niro', character: 'Murray Franklin'),
        CastMemberModel(name: 'Zazie Beetz', character: 'Sophie Dumond'),
      ],
    ),
    MovieModel(
      id: 'across-the-spider-verse',
      title: 'Spider-Man: Across the Spider-Verse',
      overview:
          'Miles Morales is pulled across the multiverse and meets a society of Spider-People, but '
          'clashes with them when they disagree on how to deal with a new threat.',
      posterUrl: '$_image/8Vt6mWEReuy4Of61Lnj5Xj704m8.jpg',
      genres: ['Action', 'Adventure', 'Animation'],
      releaseYear: 2023,
      durationMinutes: 140,
      rating: 8.4,
      popularity: 89,
      isTrending: true,
      cast: [
        CastMemberModel(name: 'Shameik Moore', character: 'Miles Morales (voice)'),
        CastMemberModel(name: 'Hailee Steinfeld', character: 'Gwen Stacy (voice)'),
        CastMemberModel(name: 'Oscar Isaac', character: "Miguel O'Hara (voice)"),
      ],
    ),
    MovieModel(
      id: 'forrest-gump',
      title: 'Forrest Gump',
      overview:
          'A kind-hearted man with a simple outlook drifts through some of the biggest moments of '
          'twentieth-century America, while never losing sight of his childhood love.',
      posterUrl: '$_image/arw2vcBveWOVZr6pxd9XTd1TdQa.jpg',
      genres: ['Comedy', 'Drama', 'Romance'],
      releaseYear: 1994,
      durationMinutes: 142,
      rating: 8.5,
      popularity: 79,
      cast: [
        CastMemberModel(name: 'Tom Hanks', character: 'Forrest Gump'),
        CastMemberModel(name: 'Robin Wright', character: 'Jenny Curran'),
        CastMemberModel(name: 'Gary Sinise', character: 'Lt. Dan Taylor'),
      ],
    ),
    MovieModel(
      id: 'barbie',
      title: 'Barbie',
      overview:
          'Life in Barbieland is perfect until Barbie starts having unexpected thoughts, sending her '
          'and Ken on a trip to the real world that changes how they see themselves.',
      posterUrl: '$_image/iuFNMS8U5cb6xfzi51Dbkovj7vM.jpg',
      genres: ['Adventure', 'Comedy', 'Fantasy'],
      releaseYear: 2023,
      durationMinutes: 114,
      rating: 7.0,
      popularity: 87,
      isTrending: true,
      cast: [
        CastMemberModel(name: 'Margot Robbie', character: 'Barbie'),
        CastMemberModel(name: 'Ryan Gosling', character: 'Ken'),
        CastMemberModel(name: 'America Ferrera', character: 'Gloria'),
      ],
    ),
    MovieModel(
      id: 'get-out',
      title: 'Get Out',
      overview:
          "A young man visits his girlfriend's family estate for the weekend, where an unsettling "
          'welcome slowly reveals something far more sinister than awkward small talk.',
      posterUrl: '$_image/tFXcEccSQMf3lfhfXKSU9iRBpa3.jpg',
      genres: ['Horror', 'Mystery', 'Thriller'],
      releaseYear: 2017,
      durationMinutes: 104,
      rating: 7.6,
      popularity: 72,
      cast: [
        CastMemberModel(name: 'Daniel Kaluuya', character: 'Chris Washington'),
        CastMemberModel(name: 'Allison Williams', character: 'Rose Armitage'),
        CastMemberModel(name: 'Catherine Keener', character: 'Missy Armitage'),
      ],
    ),
    MovieModel(
      id: 'la-la-land',
      title: 'La La Land',
      overview:
          'An aspiring actress and a dedicated jazz pianist fall in love in Los Angeles, but their '
          'growing ambitions begin to pull their relationship in different directions.',
      posterUrl: '$_image/uDO8zWDhfWwoFdKS4fzkUJt0Rf0.jpg',
      genres: ['Comedy', 'Drama', 'Romance'],
      releaseYear: 2016,
      durationMinutes: 128,
      rating: 7.9,
      popularity: 75,
      cast: [
        CastMemberModel(name: 'Ryan Gosling', character: 'Sebastian'),
        CastMemberModel(name: 'Emma Stone', character: 'Mia'),
        CastMemberModel(name: 'John Legend', character: 'Keith'),
      ],
    ),
  ];
}
