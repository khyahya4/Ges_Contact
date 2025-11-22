import 'package:flutter/material.dart';
import 'page2.dart';
import 'db_contact.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion de contacts',
      home: const Page1(),
    );
  }
}

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController numberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un contact'),
        backgroundColor: Colors.greenAccent,
        actions: [
          IconButton(
              icon: const Icon(Icons.list),
              onPressed: () {
                Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const page2()),
                );
              },
            )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Nom :',
              style: TextStyle(
                color: Color.fromARGB(255, 53, 207, 245),
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Entrez votre nom',
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Numéro :',
              style: TextStyle(
                color: Color.fromARGB(255, 53, 207, 245),
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: TextFormField(
                controller: numberController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Entrez votre numéro',
                ),
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: GestureDetector(
                onTap: () async {
                  final name = nameController.text.trim();
                  final num = numberController.text.trim();

                  if (name.isEmpty || num.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Veuillez remplir tous les champs'),
                        backgroundColor: Colors.redAccent,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  } else if (int.tryParse(num) == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Veuillez vérifier le numéro'),
                        backgroundColor: Colors.redAccent,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  } else {
                    // Save contact in database
                    await DatabaseHelper.instance.addContact(name, num);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Contact ajouté '),
                        backgroundColor: Colors.green,
                        duration: Duration(seconds: 2),
                      ),
                    );

                    // Navigate to Page2 (list of all contacts)
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const page2(),
                      ),
                    );

                    // Clear input fields after saving
                    nameController.clear();
                    numberController.clear();
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  decoration: BoxDecoration(
                    color: Colors.greenAccent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                 child: Row(
                     mainAxisSize: MainAxisSize.min,
                     children: const [
                      Icon(Icons.person_add, color: Colors.black),
                      SizedBox(width: 10),
                      Text(
                           'Ajouter',
                      style: TextStyle(fontSize: 18, color: Colors.black),
                     ),
                    ],
                  ),
                ),
              ),
              
            ),
          ],
        ),
      ),
    );
  }
}
