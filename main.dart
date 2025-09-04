import 'dart:ui';

import 'package:flutter/material.dart';

/*the purpose of this is to import the flutter material design library
widgets and tools for building a material design (google design system)

import - is a dart keyword to include external libraries

'package:flutter/material.dart'; - refers to the materials design package
include w/ flutter, containing widgets.

This is essential fo building Flutter Apps w/ a standard UI
 */

void main(){
  runApp(const MyApp());
  }

/* The entry point of the flutter app

void main() - main function, the starting point of any Dart Program

runApp() - is a flutter function that initialize app and attache the
root widget (MyApp) to the screen

const MyApp() -  creates an instance of the MyApp class, marked as a constant


 */
class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override // indicates this method override the "build" method from StatelessWidget
  Widget build( BuildContext context){
    return MaterialApp(

    title: 'Hello, Flutter',
    theme: ThemeData(
          primarySwatch: Colors.blue,

), //ThemeData
    home:  const MyHomePage(),
    );// Material App

  }
}


class MyHomePage extends StatelessWidget{
  const MyHomePage({super.key});

  get textAlign => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
      title: const Text('Movie2025')
    ),// App Bar
    body:  Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
      children: [
       Image.network(
           'https://m.media-amazon.com/images/M/MV5BYzdmYjc3ZGEtYTE1OS00ZjVlLWE5MzYtMTAzNzc5MWI5ZmY3XkEyXkFqcGc@._V1_.jpg',
           width:750,
           height: 750
       ),
        const Text(
          'Title: My LOVE WILL MAKE YOU DISAPPEAR',
          style:  TextStyle(fontSize:24 )
          ), // Text


        const Text(
          'Synopsis: The film centers on a woman who believes she carries a curse, '
              'leading to her fear that all her previous lovers have vanished. '
              'Her life becomes complicated when she meets a landlord who inherits the apartment building where she and her community are staying, '
              'and his own troubled past and struggles with a loan shark and his father intersect with her own life. ',
          style:  TextStyle(fontSize:15 ),

    ), // Text
        ],
      ), //Column
    ), //Center
    );// Scaffold

  }
}

/*
define as s root widget or main container

class MyApp - declares a custom class that extends StatelessWidget

StatelessWidget - flutter base class for widget that don't change (static UI)

const MyApp({super.key}); - constructor. w/ super.key passing an optional key
parameter to the parent StatelessWidget

Keys are used to identify the widget uniquely

const - ensure that the constructor creates a immutable instance.

--------------------------

  Widget build( BuildContext context) - provide contextual information about widgets
  position in the widget tree

  MaterialApp - flutter widget that sets up the apps core structure, include navigation,
  theme, home screen.

title: 'Hello, Flutter', - sets apps title, visible on the device task switcher

 theme: ThemeData(primarySwatch: Color.blue, - defines the apps visual theme w/ color
blue as the primary color.

  home:  const MyHomePage(), - sets the home screen to an instance of the homepage widget
 */

