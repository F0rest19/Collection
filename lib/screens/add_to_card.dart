// lib/screens/add_card_screen.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection_mobile/utils/date_extension.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/card.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();
  final _tagsController = TextEditingController();

  String _rarity = 'Common';
  String _category = 'Pokémon';
  String _condition = 'Mint';
  DateTime _acquisitionDate = DateTime.now();

  Future<void> _saveCard() async {
    if (!_formKey.currentState!.validate()) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final newCard = CardModel(
      id: '', // Will be set by Firestore
      name: _nameController.text,
      rarity: _rarity,
      category: _category,
      condition: _condition,
      acquisitionDate: _acquisitionDate,
      notes: _notesController.text,
      tags: _tagsController.text
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList(),
      imageUrl: null,
      collectionId: null,
      ownerId: user.uid,
      createdAt: DateTime.now(),
    );

    try {
      await FirebaseFirestore.instance.collection('cards').add(newCard.toMap());

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Card added successfully!')),
        );
        Navigator.pop(context); // Go back to home
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error saving card: $e')));
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Card')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Name
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Card Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Name is required' : null,
              ),
              const SizedBox(height: 16),

              // Rarity
              DropdownButtonFormField(
                value: _rarity,
                items: ['Common', 'Uncommon', 'Rare', 'Ultra Rare', 'Legendary']
                    .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                    .toList(),
                onChanged: (value) => setState(() => _rarity = value!),
                decoration: const InputDecoration(labelText: 'Rarity'),
              ),
              const SizedBox(height: 16),

              // Category
              DropdownButtonFormField(
                value: _category,
                items:
                    [
                          'Pokémon',
                          'Magic: The Gathering',
                          'Yu-Gi-Oh!',
                          'Sports',
                          'Other',
                        ]
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                onChanged: (value) => setState(() => _category = value!),
                decoration: const InputDecoration(labelText: 'Category'),
              ),
              const SizedBox(height: 16),

              // Condition
              DropdownButtonFormField(
                value: _condition,
                items: ['Mint', 'Near Mint', 'Good', 'Played', 'Poor']
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (value) => setState(() => _condition = value!),
                decoration: const InputDecoration(labelText: 'Condition'),
              ),
              const SizedBox(height: 16),

              // Acquisition Date
              // ✅ New: TextFormField-style date picker
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Acquisition Date',
                  hintText: 'Tap to select date',
                  prefixIcon: const Icon(Icons.calendar_today, size: 18),
                  border: const OutlineInputBorder(),
                  isDense: true,
                ),
                readOnly: true,
                controller: TextEditingController(
                  text: _acquisitionDate.toFormattedDate(), // ✅ Now works!
                ),
                onTap: () async {
                  final selectedDate = await showDatePicker(
                    context: context,
                    initialDate: _acquisitionDate,
                    firstDate: DateTime(1990),
                    lastDate: DateTime.now(),
                  );
                  if (selectedDate != null) {
                    setState(() {
                      _acquisitionDate = selectedDate;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),

              // Notes
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),

              // Tags
              TextFormField(
                controller: _tagsController,
                decoration: const InputDecoration(
                  labelText: 'Tags (comma-separated)',
                  hintText: 'e.g. holo, first-edition, gift',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _saveCard,
                child: const Text('Save Card'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
