import 'dart:async';
import 'package:flutter_application_1/class/Contacto.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class ContactoDBHelper {
  ContactoDBHelper._internal();
  static final ContactoDBHelper instance = ContactoDBHelper._internal();

  static const String _dbName = 'contactos.db';
  static const String _table = 'contactos';
  static const int _dbVersion = 1;

 static Future<Database>? _databaseFuture;
  Future<Database>? get database async {
  _databaseFuture ??= _initDB(); 
  return _databaseFuture!; 
}

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), _dbName);
    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _createSchema, 
    );
  }

  static Future _createSchema(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_table(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre  TEXT NOT NULL,
        apellido  TEXT NOT NULL,
        telefono  TEXT NOT NULL,
        direccion TEXT NOT NULL,
        icon TEXT NOT NULL,
        genero TEXT NOT NULL
      )
    ''');
  }

  Future<int> addContacto(Contacto c) async {
    final db = await database;
    return db!.insert(
      _table,
      c.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<List<Contacto>> getAllContactos() async {
    final db = await database;
    final response = await db!.query(_table, orderBy: 'nombre ASC');
    return (response.map((c) {
      return Contacto(
        id: c['id'] as int?,
        nombre: c['nombre'],
        apellido: c['apellido'],
        telefono: c['telefono'],
        direccion: c['direccion'],
        genero: c['genero'],
      );
    }).toList());
  }

  Future<List<Contacto>> getContactos({
    String? request,
    String orderBy = 'nombre ASC',
  }) async {
    final db = await database;
    final where = (request == null || request.trim().isEmpty)
        ? null
        : 'nombre LIKE?';
    final whereArgs = (where == null) ? null : ['%${request!.trim()}%'];

    final response = await db!.query(
      _table,
      where: where,
      whereArgs: whereArgs,
      orderBy: orderBy,
    );

    return response
        .map((c) {
          return Contacto(
            id: c['id'] as int,
            nombre: c['nombre'] as String,
            apellido: c['apellido'] as String,
            telefono: c['telefono'] as String,
            direccion: c['direccion'] as String,
            genero: c['genero'] as String,
          );
        })
        .toList(growable: false);
  }

  Future<Contacto?> getContactoById(int id) async {
    final db = await database;
    final response = await db!.query(
      _table,
      where: 'id=?',
      whereArgs: [id],
      limit: 1,
    );
    if (response.isEmpty) return null;
    final c = response.first;
    return Contacto(
      id: c['id'] as int,
      nombre: c['nombre'] as String,
      apellido: c['apellido'] as String,
      telefono: c['telefono'] as String,
      direccion: c['direccion'] as String,
      genero: c['genero'] as String,
    );
  }

  Future<int> updateContacto(Contacto c) async {
    final db = await database;
    return db!.update(
      _table,
      c.toMap(),
      where: 'id=?',
      whereArgs: [c.idContacto],
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<int> deleteContacto(int id) async {
    final db = await database;
    return db!.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
