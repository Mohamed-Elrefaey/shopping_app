sealed class BaseState<T> {
  const BaseState();
}

class LoadingState extends BaseState<Never> {
  const LoadingState();
}

class SuccessState<T> extends BaseState<T> {
  final T data;
  const SuccessState(this.data);
}

class ErrorState extends BaseState<Never> {
  final String error;
  const ErrorState(this.error);
}
