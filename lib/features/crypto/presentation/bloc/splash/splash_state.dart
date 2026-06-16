abstract class SplashState {}

class SplashInitial extends SplashState {}

class SplashLoading extends SplashState {}

class SplashDone extends SplashState {}

class SplashError extends SplashState {
  final String message;
  SplashError(this.message);
}
