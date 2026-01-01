import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_api_fetch/features/posts/models/post_model.dart';
import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';

part 'post_event.dart';
part 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  PostBloc() : super(PostInitial()) {
    on<PostInitialEvent>(postInitialEvent);
  }

  FutureOr<void> postInitialEvent(
    PostInitialEvent event,
    Emitter<PostState> emit,
  ) async {
    List<PostModel> posts = [];
    emit(PostLoadingState());

    try {
      final res = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      );

      final result = jsonDecode(res.body);

      for (int i = 0; i < result.length; i++) {
        PostModel post = PostModel.fromMap(result[i] as Map<String, dynamic>);
        posts.add(post);
      }

      emit(PostSuccessState(posts: posts));
    } catch (e) {
      emit(PostErrorState());
      print(e);
    }
  }
}
