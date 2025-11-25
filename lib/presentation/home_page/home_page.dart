import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/repositories/joke_repository.dart';
import 'package:flutter_project/repositories/mock_repository.dart';
import '../../domain/models/card.dart';
import '../details_page/details_page.dart';
part 'card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final Color _color = Colors.deepPurple;

  late Future<List<CardData>?> _jokesFuture;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  List<CardData>? _allJokes;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    setState(() {
      _jokesFuture = JokeRepository().loadData().then((jokes) {
        _allJokes = jokes;
        return jokes;
      });
    });
  }

  List<CardData>? _filterJokes(List<CardData>? jokes) {
    if (jokes == null) return null;
    if (_searchQuery.isEmpty) return jokes;

    return jokes.where((joke) =>
    joke.text.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        joke.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        joke.id.toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _color,
        title: Text(widget.title),
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _loadData,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 12),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
              child: CupertinoSearchTextField(
                controller: _searchController,
                onChanged: _onSearchChanged,
                placeholder: 'Поиск шуток...',
              ),
            ),
            Expanded(
              child: Body(
                jokesFuture: _jokesFuture,
                searchQuery: _searchQuery,
                onFilter: _filterJokes,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Body extends StatelessWidget {
  final Future<List<CardData>?> jokesFuture;
  final String searchQuery;
  final List<CardData>? Function(List<CardData>?) onFilter;

  const Body({
    super.key,
    required this.jokesFuture,
    required this.searchQuery,
    required this.onFilter,
  });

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
      child: Center(
        child: FutureBuilder<List<CardData>?>(
          future: jokesFuture,
          builder: (context, snapshot) {
            final filteredData = onFilter(snapshot.data);

            return SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (searchQuery.isNotEmpty && filteredData?.isEmpty == true)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'По запросу "$searchQuery" ничего не найдено',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  if (filteredData != null && filteredData.isNotEmpty)
                    ...filteredData.map((data) {
                      return _Card.fromData(
                        data,
                        onLike: (String title, bool isLiked) =>
                            _showSnackBar(context, title, isLiked),
                        onTap: () => _navToDetails(context, data),
                      );
                    }).toList(),
                  if (snapshot.connectionState == ConnectionState.waiting)
                    const CircularProgressIndicator(),
                ],
              ),
            );
          },
        ),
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