import 'package:bloc_project/todo_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoBloc extends Bloc<TodoEvent, List<String>> {
  TodoBloc() : super([]) {

    on<AddTodoEvent>((event, emit) {
      final updatedList = List<String>.from(state);
      updatedList.add(event.title);

      emit(updatedList);
    });

    on<RemoveTodoEvent>((event, emit) {
      final updatedList = List<String>.from(state);
      updatedList.removeAt(event.index);

      emit(updatedList);
    });

  }
}