import 'package:final_project_novelnest/main.dart';
import 'package:final_project_novelnest/service/library_service.dart';
import 'package:flutter/material.dart';

import './../../model/interactiveStory.dart';

const Color primaryBackgroundColor = Color.fromARGB(128, 244, 67, 54);

// widget structure
// LibraryListScreen
// ├── AppBar  (title: "NovelNest")
// ├──SearchBar (field: “Search title or author”)
// ├── Library (ListView)
// │   └── StoryTile  (repeated for each novel or story)
// │	 └──FavoriteButton
// ├──EmptyMessage ( “No novel found”, shown when nothing matches)
// └── AppBottomNavigation (Home, Favorites, History)

class Libraryscreen extends StatefulWidget {
  const new({super.key, required this.libraryService});

  final LibraryService libraryService;

  @override
  State<Libraryscreen> createState() => _LibraryscreenState();
}

class _LibraryscreenState extends State<Libraryscreen> {
  String storySelected = "Not selected";

  int _selectedIndex = 0;

  void navigateBottomBar(int value){
    setState(() {
      _selectedIndex= value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Welcome to Novel Nest"),
          backgroundColor: primaryBackgroundColor,
        ),

        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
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
                  final results = widget.libraryService.search(controller.text);

                  return results
                      .map(
                        (result) => ListTile(
                          leading: Icon(Icons.book),
                          title: Text(result.title),

                          onTap: () {
                            controller.closeView(result.title);
                            setState(() {
                              storySelected = result.title;
                            });
                          },
                        ),
                      )
                      .toList();
                },
              ),

              Text(storySelected),

              GridView.builder(
                shrinkWrap: true,

                physics: const NeverScrollableScrollPhysics(),

                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,
                crossAxisSpacing: 5,
                mainAxisSpacing: 8,
                childAspectRatio: 0.8),
                itemCount: libraryService.library.stories.length,
                itemBuilder: (context, index){
                  final story = libraryService.library.stories[index];
                  return Card(
                    color: const Color.fromARGB(146, 255, 239, 212),
                    child: Column(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 255, 242, 203)
                            ),
                            child: Center(child: Text("Picture of the story")),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: ListTile(
                            leading: Text(libraryService.library.stories[index].title),
                            trailing: Icon(Icons.favorite),
                          ),
                        )

                      ],
                    ),
                  );
                },
              ),
              
            ],
          ),
        ),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: navigateBottomBar,
            type : BottomNavigationBarType.fixed,
          items: [
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Read"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
          
        ]),
      ),
    );
  }
}
