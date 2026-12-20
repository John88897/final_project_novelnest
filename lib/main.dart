import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

// import the screen widget
import './ui/screen/libraryScreen.dart';
import './ui/screen/homeshell.dart';

import './model/library.dart';

//import the service
import './service/library_service.dart';

import "./data/stories.dart";

//create service
LibraryService libraryService = LibraryService(Library(sampleStories()));

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeShell(libraryService),
    )
  );
}
