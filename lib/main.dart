import 'package:flutter/material.dart';

import 'features/books/presentation/pages/home_page.dart';

void main() {
  runApp(
    const NexBookApp(),
  );
}

class NexBookApp
    extends StatelessWidget {

  const NexBookApp({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {

    return MaterialApp(
      debugShowCheckedModeBanner:
          false,

      title: 'NexBook',

      theme: ThemeData(
        colorScheme:
            ColorScheme.fromSeed(
          seedColor:
              Colors.indigo,
        ),
      ),

      home:
          const HomePage(),
    );
  }
}