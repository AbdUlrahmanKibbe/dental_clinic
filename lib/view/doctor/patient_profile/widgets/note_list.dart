import 'package:flutter/material.dart';
import 'note_card.dart';

class NoteList extends StatelessWidget {
  final List<String> notes;
  const NoteList({required this.notes, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: notes.map((n) => NoteCard(text: n)).toList(),
    );
  }
}
