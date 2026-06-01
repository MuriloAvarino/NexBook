import 'package:flutter/material.dart';

import '../../domain/entities/book.dart';
import '../../domain/entities/book_filter.dart';

import '../controllers/book_controller.dart';

import '../widgets/book_card.dart';

import 'book_form_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  final controller =
      BookController();

  BookFilter selectedFilter =
      BookFilter.all;

  bool loading = true;

  @override
  void initState() {
    super.initState();

    loadData();
  }

  Future<void> loadData() async {

    await controller.loadBooks();

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    final books =
        controller.getFilteredBooks(
      selectedFilter,
    );

    return Scaffold(
      appBar: AppBar(
        title:
            const Text('NexBook'),
      ),

      floatingActionButton:
          FloatingActionButton(
        child: const Icon(
          Icons.add,
        ),

        onPressed: () async {

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const BookFormPage(),
            ),
          );

          await loadData();
        },
      ),

      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : Column(
              children: [

                Padding(
                  padding:
                      const EdgeInsets.all(
                    12,
                  ),

                  child:
                      DropdownButtonFormField<
                          BookFilter>(
                    value:
                        selectedFilter,

                    decoration:
                        const InputDecoration(
                      border:
                          OutlineInputBorder(),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value:
                            BookFilter.all,
                        child: Text(
                          'Todos',
                        ),
                      ),

                      DropdownMenuItem(
                        value:
                            BookFilter.read,
                        child: Text(
                          'Lidos',
                        ),
                      ),

                      DropdownMenuItem(
                        value:
                            BookFilter.unread,
                        child: Text(
                          'Não Lidos',
                        ),
                      ),
                    ],

                    onChanged: (value) {

                      setState(() {

                        selectedFilter =
                            value!;

                      });
                    },
                  ),
                ),

                Expanded(
                  child:
                      ReorderableListView.builder(
                    itemCount:
                        books.length,

                    onReorder: (
                      oldIndex,
                      newIndex,
                    ) async {

                      await controller
                          .reorderBooks(
                        oldIndex,
                        newIndex,
                      );

                      setState(() {});
                    },

                    itemBuilder:
                        (
                      context,
                      index,
                    ) {

                      final Book book =
                          books[index];

                      return BookCard(
                        key: ValueKey(
                          book.id,
                        ),

                        book: book,

                        onReadChanged:
                            (
                          value,
                        ) async {

                          await controller
                              .markBookAsRead(
                            book.id!,
                            value!,
                          );

                          setState(() {});
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}