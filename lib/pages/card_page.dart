import 'package:flutter/material.dart';

class CardPage extends StatefulWidget {
  const CardPage({super.key});

  @override
  State<CardPage> createState() => _RootPageState();
}

class _RootPageState extends State<CardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Card Page')));
  }
}
