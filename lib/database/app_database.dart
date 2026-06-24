import 'dart:async';
import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

import '../dao/person_dao.dart';
import '../entity/person.dart';

part 'app_database.g.dart'; //gerado com dart run build_runner build --delete-conflicting-outputs

@Database(version: 1, entities: [Person])
abstract class AppDatabase extends FloorDatabase {
  PersonDao get personDao;
}