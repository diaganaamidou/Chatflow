import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'auth_provider.g.dart';

@riverpod
AuthService authService(AuthServiceRef ref) => AuthService();

@riverpod
Stream<User?> authState(AuthStateRef ref) {
  return ref.watch(authServiceProvider).authStateChanges;
}
