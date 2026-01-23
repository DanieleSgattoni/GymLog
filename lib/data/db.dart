//import 'package:gym_log_refactor/models/workout.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:async';
import 'package:gym_log_refactor/models/definition.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'gym_log.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    //Dichiarazione tabella gruppi muscolari
    await db.execute('''
      CREATE TABLE groups(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        muscle_group_name TEXT NOT NULL UNIQUE
      )
    ''');

    //Inserimento gruppi muscolari di default
    final defaultGroups = [
      {"muscle_group_name": "Petto"},
      {"muscle_group_name": "Dorsali"},
      {"muscle_group_name": "Spalle"},
      {"muscle_group_name": "Bicipiti"},
      {"muscle_group_name": "Tricipiti"},
      {"muscle_group_name": "Gambe"},
      {"muscle_group_name": "Polpacci"},
      {"muscle_group_name": "Addominali"},
      {"muscle_group_name": "Avambracci"}
    ];

    //Inserimento gruppi muscolari di default
    for (final group in defaultGroups) {
      await db.insert('groups', group);
    }

    //Dichiarazione tabella esercizi
    await db.execute('''
      CREATE TABLE exercises(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        exercise_name TEXT NOT NULL UNIQUE
      )
    ''');

    final defaultExercises = [
      //Petto
      {"exercise_name": "Panca Piana"},
      {"exercise_name": "Panca Inclinata"},
      {"exercise_name": "Croci con Manubri"},
      {"exercise_name": "Chest Press"},

      //Schiena
      {"exercise_name": "Lat Machine"},
      {"exercise_name": "Trazioni alla Sbarra"},
      {"exercise_name": "Rematore con Bilanciere"},
      {"exercise_name": "Pulley"},

      //Spalle
      {"exercise_name": "Shoulder Press"},
      {"exercise_name": "Alzate Laterali"},
      {"exercise_name": "Alzate Frontali"},
      {"exercise_name": "Arnold Press"},

      //Bicipiti
      {"exercise_name": "Curl con Bilanciere"},
      {"exercise_name": "Curl con Manubri"},
      {"exercise_name": "Curl a Martello"},
      {"exercise_name": "Curl al Cavo"},

      //Tricipiti
      {"exercise_name": "French Press"},
      {"exercise_name": "Push Down"},
      {"exercise_name": "Estensioni sopra la testa"},
      {"exercise_name": "Dip alle Parallele"},

      //Gambe
      {"exercise_name": "Squat"},
      {"exercise_name": "Leg Press"},
      {"exercise_name": "Affondi"},
      {"exercise_name": "Leg Extension"},
      {"exercise_name": "Leg Curl"},
      {"exercise_name": "Calf Raise"},

      //Addominali
      {"exercise_name": "Crunch"},
      {"exercise_name": "Plank"},
      {"exercise_name": "Sit Up"},
      {"exercise_name": "Russian Twist"},

      //Full body / fondamentali
      {"exercise_name": "Deadlift"},
      {"exercise_name": "Stacco Rumeno"},
    ];

    for (final ex in defaultExercises) {
      await db.insert('exercises', ex);
    }

    //Dichiarazione tabella di associazione esercizi - gruppi muscolari
    await db.execute('''
      CREATE TABLE exercise_groups(
        exercise_id INTEGER,
        muscle_id INTEGER,
        PRIMARY KEY (exercise_id, muscle_id),
        FOREIGN KEY (exercise_id) REFERENCES exercises(id),
        FOREIGN KEY (muscle_id) REFERENCES groups(id)
      )
    ''');

    //Associazioni esercizi - gruppi muscolari
    final exerciseGroupMappings = {
      //Petto
      "Panca Piana": ["Petto"],
      "Panca Inclinata": ["Petto", "Spalle"],
      "Croci con Manubri": ["Petto"],
      "Chest Press": ["Petto", "Tricipiti"],

      //Schiena
      "Lat Machine": ["Dorsali", "Bicipiti"],
      "Trazioni alla Sbarra": ["Dorsali", "Bicipiti"],
      "Rematore con Bilanciere": ["Dorsali", "Bicipiti"],
      "Pulley": ["Dorsali", "Bicipiti"],

      //Spalle
      "Shoulder Press": ["Spalle", "Tricipiti"],
      "Alzate Laterali": ["Spalle"],
      "Alzate Frontali": ["Spalle"],
      "Arnold Press": ["Spalle", "Bicipiti"],

      //Bicipiti
      "Curl con Bilanciere": ["Bicipiti"],
      "Curl con Manubri": ["Bicipiti"],
      "Curl a Martello": ["Bicipiti", "Avambracci"],
      "Curl al Cavo": ["Bicipiti"],

      //Tricipiti
      "French Press": ["Tricipiti"],
      "Push Down": ["Tricipiti"],
      "Estensioni sopra la testa": ["Tricipiti"],
      "Dip alle Parallele": ["Petto", "Tricipiti"],

      //Gambe
      "Squat": ["Gambe", "Addominali"],
      "Leg Press": ["Gambe"],
      "Affondi": ["Gambe"],
      "Leg Extension": ["Gambe"],
      "Leg Curl": ["Gambe"],
      "Calf Raise": ["Polpacci"],

      //Addominali
      "Crunch": ["Addominali"],
      "Plank": ["Addominali"],
      "Sit Up": ["Addominali"],
      "Russian Twist": ["Addominali"],

      //Full body / fondamentali
      "Deadlift": ["Gambe", "Dorsali", "Avambracci"],
      "Stacco Rumeno": ["Gambe", "Dorsali"],
    };

    //Inserisce le associazioni nel db
    for (final entry in exerciseGroupMappings.entries) {
      final exName = entry.key;
      final exRows = await db.query(
        'exercises',
        columns: ['id'],
        where: 'exercise_name = ?',
        whereArgs: [exName],
        limit: 1,
      );
      if (exRows.isEmpty) continue;
      final exId = exRows.first['id'] as int;

      for (final gName in entry.value) {
        final gRows = await db.query(
          'groups',
          columns: ['id'],
          where: 'muscle_group_name = ?',
          whereArgs: [gName],
          limit: 1,
        );
        if (gRows.isEmpty) continue;
        final gId = gRows.first['id'] as int;

        await db.insert(
          'exercise_groups',
          {'exercise_id': exId, 'muscle_id': gId},
          conflictAlgorithm: ConflictAlgorithm.ignore,
        );
      }
    }
  }

  /// Ottiene tutti gli esercizi con i relativi gruppi muscolari associati
  Future<List<ExerciseDefinition>> getAllExercises() async {
    final db = await database;
    final result = await db.query('exercises');

    List<ExerciseDefinition> exercises = [];

    for (final e in result) {
      final exId = e['id'] as int;

      //Ottiene i gruppi muscolari associati
      final mgResult = await db.rawQuery('''
        SELECT g.muscle_group_name FROM groups g
        INNER JOIN exercise_groups eg ON eg.muscle_id = g.id
        WHERE eg.exercise_id = ?
      ''', [exId]);

      final muscleGroups = mgResult.map((mg) => mg['muscle_group_name'] as String).toList();

      //Aggiunge l'esercizio alla lista
      exercises.add(ExerciseDefinition(
        id: exId,
        name: e['exercise_name'] as String,
        muscleGroups: muscleGroups,
      ));
    }
    return exercises;
  }

  Future<void> insertExercise(String name, List<String> muscleGroups) async {
    final db = await database;

    //Inserisce l'esercizio
    final exId = await db.insert('exercises', {'exercise_name': name});

    //Associa i gruppi muscolari
    for (final mgName in muscleGroups) {
      final mgRows = await db.query(
        'groups',
        columns: ['id'],
        where: 'muscle_group_name = ?',
        whereArgs: [mgName],
        limit: 1,
      );
      if (mgRows.isEmpty) continue;
      final mgId = mgRows.first['id'] as int;

      await db.insert(
        'exercise_groups',
        {'exercise_id': exId, 'muscle_id': mgId},
      );
    }
  }

  /// Ottiene tutti i gruppi muscolari
  Future<List<String>> getMuscleGroups() async {
    final db = await database;
    final result = await db.query('groups');
    return result.map((e) => e['muscle_group_name'] as String).toList();
  }

  /// Elimina il database (per scopi di testing)
  Future<void> delete() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'gym_log.db');
    await deleteDatabase(path);
  }
}