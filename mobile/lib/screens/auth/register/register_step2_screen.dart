import 'package:flutter/material.dart';

class RegisterStep2Screen extends StatefulWidget {
  const RegisterStep2Screen({super.key});

  @override
  State<RegisterStep2Screen> createState() => _RegisterStep2ScreenState();
}

class _RegisterStep2ScreenState extends State<RegisterStep2Screen> {
  String? selectedCountry = 'Burkina Faso';
  String? selectedCity = 'Ouagadougou';
  String? selectedDenomination = 'Assemblées de Dieu';
  String? selectedChurch = 'Temple Béthel';

  final List<String> countries = [
    'Burkina Faso',
    'Côte d\'Ivoire',
    'Ghana',
    'Togo'
  ];

  final List<String> cities = ['Ouagadougou', 'Bobo-Dioulasso', 'Koudougou'];

  final List<String> denominations = [
    'Assemblées de Dieu',
    'Église Baptiste',
    'Église Protestante'
  ];

  final List<String> churches = [
    'Temple Béthel',
    'Temple Salem',
    'Temple Eben-Ezer'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Étape 2/4 - Mon Église'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sélectionnez votre église étape par étape.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 25),
            DropdownButtonFormField<String>(
              value: selectedCountry,
              decoration: const InputDecoration(
                labelText: 'Pays',
                border: OutlineInputBorder(),
              ),
              items: countries.map((country) {
                return DropdownMenuItem(
                  value: country,
                  child: Text(country),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCountry = value;
                });
              },
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: selectedCity,
              decoration: const InputDecoration(
                labelText: 'Ville',
                border: OutlineInputBorder(),
              ),
              items: cities.map((city) {
                return DropdownMenuItem(
                  value: city,
                  child: Text(city),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCity = value;
                });
              },
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: selectedDenomination,
              decoration: const InputDecoration(
                labelText: 'Dénomination',
                border: OutlineInputBorder(),
              ),
              items: denominations.map((denomination) {
                return DropdownMenuItem(
                  value: denomination,
                  child: Text(denomination),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedDenomination = value;
                });
              },
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: selectedChurch,
              decoration: const InputDecoration(
                labelText: 'Église locale',
                border: OutlineInputBorder(),
              ),
              items: churches.map((church) {
                return DropdownMenuItem(
                  value: church,
                  child: Text(church),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedChurch = value;
                });
              },
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/register-step3');
                },
                child: const Text('Continuer'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
