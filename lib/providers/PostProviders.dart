import 'package:demoapicall/core/networks/DioClient.dart';
import 'package:demoapicall/core/networks/LoginState.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../core/networks/PostState.dart';
import '../data/source/remote/LoginApiService.dart';
import '../data/source/remote/PostApiService.dart';
import '../domain/repo/PostRepository.dart';
import '../domain/repo/PostRepositoryImpl.dart';
import '../ui/viewmodels/LoginViewModel.dart';
import '../ui/viewmodels/PostViewModel.dart';

final dioProvider = Provider<Dio>((ref) => DioClient.dio);

final loginApiServiceProvider = Provider<LoginApiService>(
  (ref) => LoginApiService(ref.read(dioProvider)),
);

final postApiServiceProvider = Provider<PostApiService>(
  (ref) => PostApiService(ref.read(dioProvider)),
);

// Repo
final postRepositoryProvider = Provider<PostRepository>(
  (ref) => PostRepositoryImpl(ref.read(postApiServiceProvider)),
);

// ViewModel (StateNotifier)
final postViewModelProvider = StateNotifierProvider<PostViewModel, PostState>(
  (ref) => PostViewModel(ref.read(postRepositoryProvider)),
);

final loginViewModelProvider =
    StateNotifierProvider<LoginViewModel, LoginState>(
      (ref) => LoginViewModel(ref.read(loginApiServiceProvider)),
    );
