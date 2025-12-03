import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/components/utils/debounce.dart';
import 'package:flutter_project/presentation/home_page/bloc/events.dart';
import 'package:flutter_project/repositories/joke_repository.dart';
import 'package:flutter_project/repositories/mock_repository.dart';
import '../../domain/models/card.dart';
import '../details_page/details_page.dart';
import 'bloc/bloc.dart';
import 'bloc/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'card.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text(title),
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              context.read<HomeBloc>().add(HomeRefreshDataEvent());
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
              child: _SearchField(),
            ),
            Expanded(
              child: _Body(),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return CupertinoSearchTextField(
          controller: _controller,
          onChanged: (query) {
            Debounce.run(() => context.read<HomeBloc>().add(HomeSearchEvent(query)));
          },
          onSubmitted: (_) {
            FocusScope.of(context).unfocus();
          },
          placeholder: 'Поиск шуток...',
        );
      },
    );
  }
}

class _Body extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.deepPurple.shade100,
            Colors.blue.shade100,
            Colors.cyan.shade100,
          ],
        ),
      ),
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {

          if (state.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }


          if (state.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    state.error!,
                    style: TextStyle(
                      color: Colors.red.shade700,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<HomeBloc>().add(HomeLoadDataEvent());
                    },
                    child: const Text('Попробовать снова'),
                  ),
                ],
              ),
            );
          }

          final filteredJokes = state.filteredJokes;

          if (state.searchQuery.isNotEmpty && filteredJokes.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'По запросу "${state.searchQuery}" ничего не найдено',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.grey.shade600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ...filteredJokes.map((data) {
                  return _Card.fromData(
                    data,
                    onLike: (String title, bool isLiked) =>
                        _showSnackBar(context, title, isLiked),
                    onTap: () => _navToDetails(context, data),
                  );
                }).toList(),

                if (state.jokes == null && !state.isLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Text('Нажмите обновить для загрузки шуток'),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _navToDetails(BuildContext context, CardData data) {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => DetailsPage(data)),
    );
  }

  void _showSnackBar(BuildContext context, String title, bool isLiked) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: isLiked ? Colors.deepPurple : Colors.grey.shade700,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(16),
          elevation: 6,
          duration: const Duration(seconds: 1),
          content: Row(
            children: [
              Icon(
                isLiked ? Icons.favorite : Icons.heart_broken,
                color: Colors.white,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  isLiked ? '"$title" понравилось' : '"$title" не понравилось',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}