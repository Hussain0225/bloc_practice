import 'package:bloc_project/app.dart';
import 'package:bloc_project/todo_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => TodoBloc(),
      child:  MyApp(),
    ),
  );
}