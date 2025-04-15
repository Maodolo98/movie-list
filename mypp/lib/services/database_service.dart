// // services/database_service.dart
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
// import '../models/movie.dart';

// class DatabaseService {
//   static final DatabaseService _instance = DatabaseService._internal();
//   static Database? _database;

//   factory DatabaseService() => _instance;

//   DatabaseService._internal();

//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDatabase();
//     return _database!;
//   }

//   Future<Database> _initDatabase() async {
//     String path = join(await getDatabasesPath(), 'movies_database.db');
//     return await openDatabase(
//       path,
//       version: 1,
//       onCreate: _createDb,
//     );
//   }

//   Future<void> _createDb(Database db, int version) async {
//     await db.execute('''
//       CREATE TABLE movies(
//         id TEXT PRIMARY KEY,
//         title TEXT,
//         genre TEXT,
//         imdbRating TEXT,
//         poster TEXT,
//         description TEXT,
//         year TEXT,
//         actors TEXT,
//         director TEXT,
//         runtime TEXT
//       )
//     ''');
//   }

//   Future<void> insertMovies(List<Movie> movies) async {
//     final Database db = await database;
//     Batch batch = db.batch();

//     for (var movie in movies) {
//       batch.insert(
//         'movies',
//         {
//           'id': movie.id,
//           'title': movie.title,
//           'genre': movie.genre,
//           'imdbRating': movie.imdbRating,
//           'poster': movie.poster,
//           'description': movie.description,
//           'year': movie.year,
//           'actors': movie.actors.join(','),
//           'director': movie.director,
//           'runtime': movie.runtime,
//         },
//         conflictAlgorithm: ConflictAlgorithm.replace,
//       );
//     }

//     await batch.commit();
//   }

//   Future<List<Movie>> getMovies() async {
//     final Database db = await database;
//     final List<Map<String, dynamic>> maps = await db.query('movies');

//     return List.generate(maps.length, (i) {
//       return Movie(
//         id: maps[i]['id'],
//         title: maps[i]['title'],
//         genre: maps[i]['genre'],
//         imdbRating: maps[i]['imdbRating'],
//         poster: maps[i]['poster'],
//         description: maps[i]['description'],
//         year: maps[i]['year'],
//         actors: maps[i]['actors'].split(','),
//         director: maps[i]['director'],
//         runtime: maps[i]['runtime'],
//       );
//     });
//   }

//   Future<List<Movie>> searchMovies(String query) async {
//     final Database db = await database;
//     final List<Map<String, dynamic>> maps = await db.query(
//       'movies',
//       where: 'title LIKE ?',
//       whereArgs: ['%$query%'],
//     );

//     return List.generate(maps.length, (i) {
//       return Movie(
//         id: maps[i]['id'],
//         title: maps[i]['title'],
//         genre: maps[i]['genre'],
//         imdbRating: maps[i]['imdbRating'],
//         poster: maps[i]['poster'],
//         description: maps[i]['description'],
//         year: maps[i]['year'],
//         actors: maps[i]['actors'].split(','),
//         director: maps[i]['director'],
//         runtime: maps[i]['runtime'],
//       );
//     });
//   }
// }