import 'package:flutter/material.dart';

// FUNCTION TO UPDATE NUMBER
Future<void> showUpdateDialog({
  required BuildContext context,
  required String oldName,
  required String oldNumber,
  required Function(String newNumber) onUpdate,
}) async {
  TextEditingController numberController =
      TextEditingController(text: oldNumber);

  await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("Modifier numéro de $oldName"),
        content: TextField(
          controller: numberController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: "Nouveau numéro"),
        ),
        actions: [
          TextButton(
            child: const Text("Annuler"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: const Text("Modifier"),
            onPressed: () {
              onUpdate(numberController.text.trim());
              Navigator.pop(context);
            },
          ),
        ],
      );
    },
  );
}
