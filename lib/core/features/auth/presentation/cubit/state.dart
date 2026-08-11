abstract class AuthState {}

// AuthInitial
class AuthInitial extends AuthState {}


// Auth
class AuthLoading extends AuthState {}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

class AuthSuccess extends AuthState {}