import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'database/app_database.dart';
import 'viewmodel/person_viewmodel.dart';
import 'ui/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = await $FloorAppDatabase.databaseBuilder('app_database.db').build();

  runApp(
    ChangeNotifierProvider(
      create: (_) => PersonViewModel(database.personDao),
      child: const MaterialApp(
        title: 'PC.10',
        home: HomePage(),
      ),
    ),
  );
}