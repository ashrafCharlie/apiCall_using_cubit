abstract class ApiState {}


class ApiLoding extends ApiState {}

class ApiLodded extends ApiState {
  final List<dynamic> post;
  ApiLodded(this.post);
}

class ApiError extends ApiState {
  final String errorMsg;
  ApiError(this.errorMsg);
}
