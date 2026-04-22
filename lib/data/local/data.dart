// ignore_for_file: non_constant_identifier_names
import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static final String Table_Name = "note";
  static final String Column_id = "id";
  static final String Column_Title = "title";
  static final String Column_age = "age";
  static final String Column_Descritpion = "desc";
  static final String Column_email = "email";

  
  DBHelper._();
  static DBHelper getInstance() {
    return DBHelper._();
  }

  Database? myDB;
  //open Database if exist other wise create database

  Future<Database> getDB() async {
    if (myDB != null) {
      return myDB!;
    } else {
      myDB = await openDB();
      return myDB!;
    }
  }

  Future<Database> openDB() async {
    Directory appDirectory = await getApplicationDocumentsDirectory();
    String dbPath = join(appDirectory.path, "note.db");
    return await openDatabase(
      dbPath,
      onCreate: (db, version) {
        // Create tables here
        db.execute(
          "create table $Table_Name($Column_id integer primary key autoincrement, $Column_Title text,$Column_Descritpion text,$Column_Descritpion text,$Column_email text)",
        );
      },
      version: 1,
    );
  }

  Future<bool> addTable({
    required String title,
    required String desc,
    required String age,
    required String email,
  }) async {
    var db = await getDB();
    int rowsEffected = await db.insert(Table_Name, {
      Column_Title: title,
      Column_age: age,
      Column_Descritpion: desc,
      Column_email: email,
    });

    return rowsEffected > 0;
  }

  


  Future<List<Map<String, dynamic>>> getAllTables() async {
    var db = await getDB();
    List<Map<String, dynamic>> mData = await db.query(Table_Name);
    return mData;
  }

  //Update here
  Future<bool> updateTable({
    required int id,
    required String title,
    required String desc,
    required String age,
    required String email,
  }) async {
    var db = await getDB();
    int rowsEffected = await db.update(Table_Name, {
      Column_Title: title,
      Column_Descritpion: desc,
      Column_age: age,
      Column_email: email,
    }, where: "$Column_id = $id");
    return rowsEffected > 0;
  }

  Future<bool> deleteTables({required int id}) async {
    var db = await getDB();
    int rowsEffected = await db.delete(
      Table_Name,
      where: "$Column_id = ?",
      whereArgs: ['$id'],
    );
    return rowsEffected > 0;
  }
}
