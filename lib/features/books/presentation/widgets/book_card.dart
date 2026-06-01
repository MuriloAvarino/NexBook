import 'dart:io';

import 'package:flutter/material.dart';

import '../../domain/entities/book.dart';

class BookCard extends StatelessWidget {

  final Book book;

  final ValueChanged<bool?> onReadChanged;

  const BookCard({
    super.key,
    required this.book,
    required this.onReadChanged,
  });

  @override
  Widget build(
    BuildContext context,
  ) {

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),

      child: Padding(
        padding: const EdgeInsets.all(8),

        child: Row(
          children: [

            SizedBox(
              width: 70,
              height: 100,

              child: book.imagePath != null

                  ? ClipRRect(
                      borderRadius:
                          BorderRadius.circular(
                        8,
                      ),

                      child: Image.file(
                        File(
                          book.imagePath!,
                        ),

                        fit: BoxFit.cover,
                      ),
                    )

                  : Container(
                      decoration:
                          BoxDecoration(
                        color:
                            Colors.grey[300],

                        borderRadius:
                            BorderRadius
                                .circular(
                          8,
                        ),
                      ),

                      child: const Icon(
                        Icons.book,
                        size: 40,
                      ),
                    ),
            ),

            const SizedBox(
              width: 12,
            ),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    book.title,

                    style:
                        const TextStyle(
                      fontSize: 16,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 6,
                  ),

                  Text(
                    book.authorName,

                    style:
                        const TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            Checkbox(
              value: book.isRead,

              onChanged:
                  onReadChanged,
            ),
          ],
        ),
      ),
    );
  }
}