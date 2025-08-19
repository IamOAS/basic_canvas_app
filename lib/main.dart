import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/providers/drawing_provider.dart';
import 'views/home/home_view.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (BuildContext context) => DrawingProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        ),
        home: const HomeScreen(),
      ),
    ),
  );
}
