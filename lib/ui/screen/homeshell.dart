import 'package:final_project_novelnest/main.dart';
import 'package:final_project_novelnest/service/reader_service.dart';
import "package:flutter/material.dart";
import './../../model/reader.dart';

import './../../service/library_service.dart';

import './libraryScreen.dart';
import './favoritesScreen.dart';
import './readingHistoryScreen.dart';

import './../widget/appButtomNavigation.dart';

class HomeShell extends StatefulWidget {
  const HomeShell(this.libraryService, {super.key, required this.readerService, required this.reader});

  final LibraryService libraryService;
  final ReaderService readerService;
  final Reader reader;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {

  int currentIndex=0;

  final List<String> title = ["Story", "My favorite", "History"];

  final List<Widget> screens = [Libraryscreen(libraryService: libraryService, reader: reader, readerService: readerService,), 
  Favoritesscreen(readerService: ReaderService(libraryService),),
  Readinghistoryscreen(),
  ];


  void navigateBottomBar(int value){
    setState(() {
      currentIndex=value;
    });
  } 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title[currentIndex]),
      ),

      body: IndexedStack(index: currentIndex, children: screens,),

      bottomNavigationBar: AppBottomNavigation(currentIndex: currentIndex, onSelected: (i) => setState(() => currentIndex = i ),
    )
    );
  }
}