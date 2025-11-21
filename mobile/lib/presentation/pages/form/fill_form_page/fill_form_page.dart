import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class FillFormPage extends StatelessWidget {
  final String name;
  const FillFormPage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(name),
      ),
      body: Center(
        child: Text('Ici il y aura les champs du formulaire'),
      ),
    );
  }
}
