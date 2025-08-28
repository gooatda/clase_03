import 'package:flutter/material.dart';
import 'widgets/custom_card.dart';

class HomeScreen extends StatelessWidget {
  final String username;

  const HomeScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CustomCard(
          title: "Bienvenido",
          subtitle: "senor stark",
          color: Colors.red.shade300,
        ),
        const SizedBox(height: 20),
        CustomCard(
          title: "Armadura Mark 85",
          subtitle: "Última tecnología Stark en nanobots",
          color: Colors.amber.shade700,
        ),
        const SizedBox(height: 20),
        CustomCard(
          title: " Reactor",
          subtitle: "Fuente de energía infinita",
          color: Colors.blue.shade600,
        ),
      ],
    );
  }
}
