import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/person_viewmodel.dart';
import '../entity/person.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<PersonViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('PC.10')),
      body: Column(
        children: [
          // Formulário
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Nome'),
                ),
                TextField(
                  controller: _ageController,
                  decoration: const InputDecoration(labelText: 'Idade'),
                  keyboardType: TextInputType.number,
                ),
                ElevatedButton(
                  onPressed: () async {
                    final name = _nameController.text.trim();
                    final age = _ageController.text.trim();
                    viewModel.addPerson(name, age);

                    _nameController.clear();
                    _ageController.clear();
                  },
                  child: const Text('Add'),
                ),
              ],
            ),
          ),

          // Lista do stream
          Expanded(
            child: StreamBuilder<List<Person>>(
              stream: viewModel.persons,
              builder: (context, snapshot) {
                if(snapshot.hasData){
                  final data = snapshot.data!;

                  if (data.isEmpty) {
                    return Center(child: Text("Nenhuma pessoa cadastrada"));
                  }

                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (ctx, i){
                      return Center(
                        child: Text("${data[i].name} - ${data[i].age} anos"),
                      );
                    },
                  );
                }
                else if(snapshot.hasError){
                  return Text ("Ocorreu um erro");
                }
                else {
                  return CircularProgressIndicator();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}