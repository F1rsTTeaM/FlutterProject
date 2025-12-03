import 'package:flutter/material.dart';
import 'package:flutter_project/presentation/home_page/bloc/bloc.dart';
import 'package:flutter_project/presentation/home_page/bloc/events.dart';
import 'package:flutter_project/presentation/home_page/home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project/repositories/joke_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<JokeRepository>(
      create: (_) => JokeRepository(),
      child: BlocProvider<HomeBloc>(
        create: (context) => HomeBloc(context.read<JokeRepository>())
          ..add(HomeLoadDataEvent()),
        child: MaterialApp(
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          home: const MyHomePage(title: "Генератор кринжа"),
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}





