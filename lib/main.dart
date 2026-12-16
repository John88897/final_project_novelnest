import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

// import the screen widget
import './ui/screen/libraryScreen.dart';

//import the service
import './service/library_service.dart';

//create service
LibraryService libraryService = LibraryService(library);

void main() {
  runApp(Libraryscreen(libraryService: libraryService,));
}
