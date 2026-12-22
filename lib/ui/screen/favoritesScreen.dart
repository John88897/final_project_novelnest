 import 'package:flutter/material.dart';

 import '../../service/reader_service.dart';

class Favoritesscreen extends StatelessWidget {
  Favoritesscreen({super.key, required this.readerService});

  final ReaderService readerService;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
                  SearchAnchor(
            builder: (context, controller) => SearchBar(
              controller: controller,
              leading: Icon(Icons.search),

              hintText: "Harry Potter",

              backgroundColor: WidgetStateProperty.all(
                Color.fromARGB(255, 255, 230, 230),
              ),

              onTap: () {
                if (!controller.isOpen) {
                  controller.openView();
                }
              },
              onChanged: (_) {
                if (!controller.isOpen) {
                  controller.openView();
                }
              },
            ),

            suggestionsBuilder: (context, controller) {
              final results =readerService.libraryService.search(controller.text);

              return results
                  .map(
                    (result) => ListTile(
                      leading: Icon(Icons.book),
                      title: Text(result.title),

                      onTap: () {
                        controller.closeView(result.title);
                      },
                    ),
                  )
                  .toList();
            },
          ),

      ],
    );
  }
}