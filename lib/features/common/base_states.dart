class BaseStates<T> {
  Status status = Status.initial;

  bool get isLoading => status == Status.loading;
  bool get isSuccess => status == Status.success;
  bool get isError => status == Status.error;
  T? data;
  String? errorMessage;

  BaseStates.initial();

  BaseStates.loading({this.errorMessage = '', this.data}) {
    status = Status.loading;
  }

  BaseStates.success({this.errorMessage = '', this.data}) {
    ;
    status = Status.success;
  }

  BaseStates.error({this.errorMessage = '', this.data}) {
    status = Status.error;
  }
}

enum Status { initial, loading, success, error }
