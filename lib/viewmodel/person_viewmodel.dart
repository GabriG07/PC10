import 'package:flutter/foundation.dart';
import '../dao/person_dao.dart';
import '../entity/person.dart';

class PersonViewModel extends ChangeNotifier {
  final PersonDao _personDao;

  PersonViewModel(this._personDao);

  // A tela vai escutar este stream com um StreamBuilder
  Stream<List<Person>> get persons => _personDao.findAllPersonsAsStream();

  Future<void> addPerson(String name, String ageText) async {
    final age = int.tryParse(ageText);

    if (name.trim().isEmpty || age == null) {
      return;
    }

    final person = Person(name: name.trim(), age: age);
    await _personDao.insertPerson(person);
  }
}