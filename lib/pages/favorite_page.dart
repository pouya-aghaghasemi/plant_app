import 'package:flutter/material.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _RootPageState();
}

class _RootPageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Favorite Page')));
  }
}
