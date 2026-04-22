import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/army_list.dart';
import '../state/army_repository.dart';

class AddArmyScreen extends StatefulWidget {
  const AddArmyScreen({super.key});

  static const route = '/add-army';

  @override
  State<AddArmyScreen> createState() => _AddArmyScreenState();
}

class _AddArmyScreenState extends State<AddArmyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  String? _jsonText;
  String? _fileName;
  bool _saving = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickJson() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: <String>['json'],
      withData: true,
    );

    if (result == null || result.files.isEmpty) {
      return;
    }

    final file = result.files.single;
    final bytes = file.bytes;
    if (bytes == null) {
      _showSnack('Impossible de lire le fichier sélectionné.');
      return;
    }

    setState(() {
      _jsonText = utf8.decode(bytes);
      _fileName = file.name;
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    if (_jsonText == null) {
      _showSnack('Veuillez sélectionner un fichier JSON NewRecruit.');
      return;
    }

    Map<String, dynamic> parsed;
    try {
      parsed = Map<String, dynamic>.from(jsonDecode(_jsonText!) as Map);
    } catch (_) {
      _showSnack('Le JSON est invalide ou non supporté.');
      return;
    }

    setState(() => _saving = true);
    final repo = context.read<ArmyRepository>();
    final army = ArmyList(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      rawJson: parsed,
      importedAt: DateTime.now(),
    );

    await repo.addArmy(army);
    if (!mounted) return;

    setState(() => _saving = false);
    _showSnack('Liste d\'armée enregistrée.');
    Navigator.pop(context);
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter une liste d\'armée')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nom de la liste',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nom obligatoire';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _pickJson,
                icon: const Icon(Icons.file_open),
                label: const Text('Importer un JSON NewRecruit'),
              ),
              if (_fileName != null) ...<Widget>[
                const SizedBox(height: 8),
                Text('Fichier sélectionné : $_fileName'),
              ],
              const Spacer(),
              FilledButton.icon(
                onPressed: _saving ? null : _save,
                icon: const Icon(Icons.save),
                label: Text(_saving ? 'Enregistrement...' : 'Enregistrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
