import 'package:flutter/material.dart';

class ChurchSelector extends StatelessWidget {
  final String? selectedChurch;
  final List<String> churches;
  final void Function(String?) onChanged;

  const ChurchSelector({
    super.key,
    required this.selectedChurch,
    required this.churches,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selectedChurch,
      decoration: InputDecoration(
        labelText: 'Sélectionner une église',
        prefixIcon: const Icon(Icons.church),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      items: churches.map((church) {
        return DropdownMenuItem(
          value: church,
          child: Text(church),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
