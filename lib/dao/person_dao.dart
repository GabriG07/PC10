import 'package:floor/floor.dart';
import '../entity/person.dart';

@dao
abstract class PersonDao{
  @insert
  Future<void> insertPerson(Person person);

  @Query('SELECT * FROM Person')
  Stream<List<Person>> findAllPersonsAsStream();
}