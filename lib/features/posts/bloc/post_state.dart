// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'post_bloc.dart';

@immutable
sealed class PostState {}

abstract class PostActionState extends PostState {}

final class PostInitial extends PostState {}

class PostLoadingState extends PostState {}

class PostSuccessState extends PostState {
  final List<PostModel> posts;
  PostSuccessState({required this.posts});
}

class PostErrorState extends PostState {
  final String errorMsg;

  PostErrorState({required this.errorMsg});
}
