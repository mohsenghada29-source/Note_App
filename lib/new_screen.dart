import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled3/manager/cubit/news_api_cubit.dart';
import 'package:untitled3/services/articles.dart';

class NewScreen extends StatelessWidget {
  const NewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      //عملت حقن
      create: (context) => NewsApiCubit()..getNews(),
      child: Scaffold(
        appBar: AppBar(title: Text("API", style: TextStyle(fontSize: 20))),
        body: BlocBuilder<NewsApiCubit, NewsApiState>(
          builder: (context, state) {
            if (state is NewsApiloading) {
              return Center(child: CircularProgressIndicator());
            } else if (state is NewsApiError) {
              return Center(child: Text(state.messege));
            } else if (state is NewsApiloaded) {
              print(Articles);
              return ListView.separated(
                //
                itemBuilder: (context, index) {
                  return ListTile(
                    tileColor: Colors.blueGrey,
                    title: Text(state.articles[index].name!),
                    leading: Text(state.articles[index].category!),
                    trailing: Text(state.articles[index].country!),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 10);
                },
                itemCount: state.articles.length,
              );
            } else {
              return SizedBox(height: 20);
            }
          },
        ),
      ),
    );
  }
}
