import 'package:final_project_novelnest/service/library_service.dart';
import 'package:flutter/material.dart';
import './../../service/library_service.dart';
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
                builder: (context, controller) =>  SearchBar(
                  leading: Icon(
                    Icons.search
                  ),
                          
                  hintText: "Harry Potter",
                
                   backgroundColor:  WidgetStateProperty.all(Color.fromARGB(255, 255, 230, 230))
                ),


                suggestionsBuilder: (context, controller){
                  final query = controller.text.toLowerCase();
                  final results = widget.libraryService.library.stories.where(
                    (story){
                      return story.title.contains(query);
                    }
                  );

                  return results.map((result)=>
                  ListTile(
                    leading: Icon(
                      Icons.book
                    ),
                    title: Text(result.title),
                    onTap: (){
                      setState(() {
                        storySelected = result.title;
                      });
                    }

                  )).toList();
                },
              ),

              Text(storySelected),
            ],
          ),
        ),
      ),
    );
  }
}