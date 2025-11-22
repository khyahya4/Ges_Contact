import 'package:flutter/material.dart';

import 'db_contact.dart';
import 'dialog_utils.dart';


class page2 extends StatefulWidget {

  const page2({super.key});
  @override

  State<page2> createState() => _page2State();
}

class _page2State extends State<page2> {

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text('Contacts enregistrés'),

        backgroundColor: Colors.greenAccent,

      ),

      body: Padding(

        padding: const EdgeInsets.all(16.0),

        child: FutureBuilder<List<Map<String, dynamic>>>(

          future: DatabaseHelper.instance.getContacts(),

          builder: (context, snapshot) {

            if (snapshot.connectionState == ConnectionState.waiting) {

              return const Center(child: CircularProgressIndicator());

            }



            if (!snapshot.hasData || snapshot.data!.isEmpty) {

              return const Center(child: Text('Aucun contact trouvé'));

            }
            final contacts = snapshot.data!;
            return ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final contact = contacts[index];
                return Card(

                  margin: const EdgeInsets.symmetric(vertical: 5),
                  child: ListTile(

                    leading: CircleAvatar(

                      backgroundColor: const Color.fromARGB(255, 53, 207, 245),

                      child: Text(contact['name'][0].toUpperCase()),

                    ),

                    title: Text(contact['name']),

                    subtitle: Text(contact['number']),
                    // UPDATE + DELETE BUTTONS
                    trailing: Row(
                          mainAxisSize: MainAxisSize.min,  
                        children: [
                          // UPDATE BUTTON
                          IconButton(

                            icon: const Icon(Icons.edit, color: Colors.blue),

                            onPressed: () async {

                              await showUpdateDialog(

                                context: context,
                                oldName: contact['name'],
                                oldNumber: contact['number'],
                                onUpdate: (newNumber) async {

                                  await DatabaseHelper.instance.updateContact(

                                    contact['id'],

                                    newNumber,

                                  );

                                  setState(() {}); // refresh UI

                                },

                              );

                            },

                          ),



                          // DELETE BUTTON

                          IconButton(

                            icon: const Icon(Icons.delete, color: Colors.red),

                            onPressed: () async {

                              await DatabaseHelper.instance.deleteContact(contact['id']);
                              setState(() {}); // refresh list
                              ScaffoldMessenger.of(context).showSnackBar(

                                const SnackBar(

                                  content: Text('Contact supprimé'),

                                  backgroundColor: Colors.red,

                                ),
                              );
                            },
                          ),
                        ],
                    ),

                  ),

                );

              },

            );

          },

        ),

      ),

    );

  }

}
