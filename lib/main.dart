import 'package:flutter/material.dart';

void main() => runApp(const RaillerApp());

class RaillerApp extends StatelessWidget {
  const RaillerApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Railler Poultry Doctor UG',
      theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final diseases = [
      ['Newcastle Disease', 'Twisted neck, green diarrhoea, sudden deaths. Vaccinate with Lasota. Isolate sick birds.'],
      ['Coccidiosis', 'Bloody droppings, ruffled feathers. Use Amprolium in drinking water. Keep litter dry.'],
      ['Fowl Typhoid', 'Yellow-green diarrhoea, loss of appetite. Use antibiotics from agrovet.'],
      ['Infectious Coryza', 'Swollen face, nasal discharge, bad smell. Isolate and treat early.'],
      ['Gumboro (IBD)', 'Chicks 3-6 weeks, watery diarrhoea, trembling. Vaccinate on schedule.'],
      ['Worms', 'Weight loss, pale comb. Deworm every 3 months with Piperazine.'],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Railler Poultry Doctor UG')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Common Poultry Diseases', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Tap a disease to see signs and first aid. Always confirm with a veterinary officer.'),
          const SizedBox(height: 16),
          ...diseases.map((d) => Card(
            child: ExpansionTile(
              leading: const Icon(Icons.medical_services, color: Colors.green),
              title: Text(d[0], style: const TextStyle(fontWeight: FontWeight.bold)),
              children: [Padding(padding: const EdgeInsets.all(16), child: Text(d[1]))],
            ),
          )),
        ],
      ),
    );
  }
}
