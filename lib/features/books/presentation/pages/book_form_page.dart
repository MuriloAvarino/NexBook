import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../authors/domain/entities/author.dart';
import '../../../authors/presentation/controllers/author_controller.dart';

import '../controllers/book_controller.dart';

class BookFormPage extends StatefulWidget {
  const BookFormPage({super.key});

  @override
  State<BookFormPage> createState() =>
      _BookFormPageState();
}

class _BookFormPageState
    extends State<BookFormPage> {

  final titleController =
      TextEditingController();

  final bookController =
      BookController();

  final authorController =
      AuthorController();

  final picker = ImagePicker();

  List<Author> authors = [];

  Author? selectedAuthor;

  String? imagePath;

  bool loading = true;

  @override
  void initState() {
    super.initState();

    loadAuthors();
  }

  Future<void> loadAuthors() async {

    await authorController.loadAuthors();

    authors =
        authorController.authors;

    if (authors.isNotEmpty) {
      selectedAuthor =
          authors.first;
    }

    setState(() {
      loading = false;
    });
  }

  Future<void> selectImage() async {

    final image =
        await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image == null) return;

    setState(() {
      imagePath = image.path;
    });
  }

  Future<void> saveBook() async {

    if (titleController.text
        .trim()
        .isEmpty) {
      return;
    }

    if (selectedAuthor == null) {
      return;
    }

    await bookController.loadBooks();

    await bookController.addBook(
      title:
          titleController.text.trim(),
      authorId:
          selectedAuthor!.id!,
      authorName:
          selectedAuthor!.name,
      imagePath:
          imagePath,
    );

    if (mounted) {
      Navigator.pop(context);
    }
  }

  Future<void>
      showAddAuthorDialog() async {

    final controller =
        TextEditingController();

    await showDialog(
      context: context,
      builder: (context) {

        return AlertDialog(
          title: const Text(
            'Adicionar Autor',
          ),

          content: TextField(
            controller:
                controller,
            decoration:
                const InputDecoration(
              labelText:
                  'Nome do Autor',
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                );
              },
              child: const Text(
                'Cancelar',
              ),
            ),

            ElevatedButton(
              onPressed:
                  () async {

                if (controller.text
                    .trim()
                    .isEmpty) {
                  return;
                }

                await authorController
                    .addAuthor(
                  controller.text
                      .trim(),
                );

                await authorController
                    .loadAuthors();

                authors =
                    authorController
                        .authors;

                selectedAuthor =
                    authors.last;

                if (mounted) {

                  Navigator.pop(
                    context,
                  );

                  setState(() {});
                }
              },
              child: const Text(
                'Salvar',
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Novo Livro',
        ),
      ),

      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : Padding(
              padding:
                  const EdgeInsets.all(
                16,
              ),

              child:
                  SingleChildScrollView(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .stretch,

                  children: [

                    TextField(
                      controller:
                          titleController,

                      decoration:
                          const InputDecoration(
                        labelText:
                            'Título',
                        border:
                            OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    Row(
                      children: [

                        Expanded(
                          child:
                              DropdownButtonFormField<
                                  Author>(
                            value:
                                selectedAuthor,

                            decoration:
                                const InputDecoration(
                              labelText:
                                  'Autor',
                              border:
                                  OutlineInputBorder(),
                            ),

                            items: authors
                                .map(
                                  (
                                    author,
                                  ) =>
                                      DropdownMenuItem<
                                          Author>(
                                    value:
                                        author,

                                    child:
                                        Text(
                                      author
                                          .name,
                                    ),
                                  ),
                                )
                                .toList(),

                            onChanged:
                                (
                              value,
                            ) {

                              setState(() {

                                selectedAuthor =
                                    value;

                              });
                            },
                          ),
                        ),

                        const SizedBox(
                          width: 8,
                        ),

                        IconButton(
                          icon:
                              const Icon(
                            Icons.add_circle,
                            size: 32,
                          ),

                          onPressed:
                              showAddAuthorDialog,
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    ElevatedButton.icon(
                      onPressed:
                          selectImage,

                      icon: const Icon(
                        Icons.image,
                      ),

                      label: const Text(
                        'Selecionar Capa',
                      ),
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    if (imagePath != null)

                      Center(
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(
                            12,
                          ),

                          child: Image.file(
                            File(
                              imagePath!,
                            ),

                            height: 200,

                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                    const SizedBox(
                      height: 32,
                    ),

                    SizedBox(
                      height: 50,

                      child:
                          ElevatedButton(
                        onPressed:
                            saveBook,

                        child:
                            const Text(
                          'Salvar Livro',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}