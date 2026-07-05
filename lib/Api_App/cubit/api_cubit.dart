import 'dart:convert';

import 'package:block_cubit_practice/Api_App/cubit/api_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class ApiCubit extends Cubit<ApiState> {
  ApiCubit() : super(ApiLoding());

  void fetchPost() async {
    emit(ApiLoding());
    try {
      final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> postList = jsonDecode(response.body);
        emit(ApiLodded(postList));
      } else {
        emit(ApiError("Data Not found...Error Code: ${response.statusCode}"));
      }
    } catch (e) {
      emit(ApiError("Server Failed....Error: ${e.toString()}"));
    }
  }
}
