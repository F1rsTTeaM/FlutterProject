import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _color,
        title: Text(widget.title),
      ),
      body: Body(),
    );
  }
}

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context){
    final data = [
      CardData(
        text: "Huh",
        description: "description",
        imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1439328222532599930/image.png?ex=69200d1d&is=691ebb9d&hm=cfae773bf63b37aefcbc8e0a4258dbc7c3cd52d185e630dfba151527390b9476&=&format=webp&quality=lossless",
        icon: Icons.question_mark,
        color: Colors.blue,
      ),
      CardData(
        text: "Yuppy",
        description: "123",
        icon: Icons.accessibility_new_sharp,
        imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1440321354959163392/Uraaaa.png?ex=69205e4a&is=691f0cca&hm=565ccb419924374a1e63c4d92d3b67f92ad85781b9482d8ce78c6c44ac237302&=&format=webp&quality=lossless&width=603&height=569",
        color: Colors.cyan,
      ),
      CardData(
        text: "Good morning",
        description: "Vietnam",
        icon: Icons.sunny,
        imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1439883017123528724/2000_.png?ex=6920178f&is=691ec60f&hm=793a93a7b4cc4add6d549d460b2d2920108956cd44a4f9a45773fde89b949a7b&=&format=webp&quality=lossless&width=361&height=465",
        color: Colors.green,
      ),
      CardData(
        text: "Сколько?",
        description: "Не мало",
        icon: Icons.monetization_on_outlined,
        imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1439853548799000667/image.png?ex=691ffc1d&is=691eaa9d&hm=a52db1db48ff91fc1772ae2af7bc86b621b6d9634bdc416a95237cc12f1c329d&=&format=webp&quality=lossless",
        color: Colors.orange,
      ),
      CardData(
        text: "Бу",
        description: "Бежит за бегающим гвоздем",
        imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1434071792678338601/maxresdefault.jpg?ex=69200b6f&is=691eb9ef&hm=5ca0261f897f19da0634c9104759db741da29068a5261fe36b54516585d2f437&=&format=webp&width=826&height=465",
        icon: Icons.hardware_rounded,
        color: Colors.purple,
      ),
      CardData(
        text: "Кепарик",
        description: "Бегающий гвоздь",
        imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1433579660318474353/photo_2025-10-29_22-26-53.jpg?ex=69203b59&is=691ee9d9&hm=299fd02b73aef8a68d2297bff9fbdfaa273beddaec483491e5686375aa261cee&=&format=webp&width=632&height=527",
        icon: Icons.healing_sharp,
        color: Colors.pinkAccent,
      ),
    ];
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
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: data.map((data) {
              return _Card.fromData(
              data,
              onLike: (title, isLiked) =>
                  _showSnackBar(context, title, isLiked),
                onTap: () => _navToDetails(context, data),
              );
            }).toList(),
          ),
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

