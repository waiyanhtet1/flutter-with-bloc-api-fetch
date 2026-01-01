import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_api_fetch/features/posts/models/post_model.dart';
import 'package:flutter_bloc_api_fetch/features/posts/repos/post_repo.dart';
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
    emit(PostLoadingState());

    try {
      List<PostModel> posts = await PostRepo.fetchPosts();
      emit(PostSuccessState(posts: posts));
    } catch (e) {
      emit(PostErrorState(errorMsg: e.toString()));
    }
  }
}
