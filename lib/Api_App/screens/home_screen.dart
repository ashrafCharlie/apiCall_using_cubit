import 'package:block_cubit_practice/Api_App/cubit/api_cubit.dart';
import 'package:block_cubit_practice/Api_App/cubit/api_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<ApiCubit>().fetchPost();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[700],
        title: Text("Api call Using Cubit"),
        centerTitle: true,
      ),
      body: BlocConsumer<ApiCubit, ApiState>(
        listener: (context, state) {
          if (state is ApiError) {
            showDialog(
              context: context,
              builder: (context) =>
                  AlertDialog(content: Text(state.errorMsg.toString())),
            );
          }
        },
        builder: (context, state) {
          if (state is ApiLoding) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is ApiLodded) {
            return ListView.builder(
              itemCount: state.post.length,
              itemBuilder: (context, index) {
                final currentPost = state.post[index];
                return Card(
                  margin: EdgeInsets.all(15.0),
                  child: ListTile(
                    leading: CircleAvatar(child: Text(currentPost['id'].toString())),
                    title: Text(currentPost['title']),
                  ),
                );
              },
            );
          }
          return Center(
            child: Text("No data Found"),
          );
        },
      ),
    );
  }
}
