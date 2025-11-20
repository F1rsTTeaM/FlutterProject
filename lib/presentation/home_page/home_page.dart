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

  // @override
  // void initState() {
  //
  //   super.initState();
  // }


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
        imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1439328222532599930/image.png?ex=691ebb9d&is=691d6a1d&hm=fb9d5188ff4aab5790c052493dc664dac5d363240f93786169167b96a4eda5ef&=&format=webp&quality=lossless",
        icon: Icons.question_mark,
        color: Colors.blue,
      ),
      CardData(
        text: "Yuppy",
        description: "123",
        icon: Icons.accessibility_new_sharp,
        imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1440321354959163392/Uraaaa.png?ex=691f0cca&is=691dbb4a&hm=9064ff2f1dde4d6aee2688f70308ea85713b57a482a98d0eb695b89890bcae4b&=&format=webp&quality=lossless&width=603&height=569",
        color: Colors.cyan,
      ),
      CardData(
        text: "Good morning",
        description: "Vietnam",
        icon: Icons.sunny,
        imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1439883017123528724/2000_.png?ex=691ec60f&is=691d748f&hm=111fe56caaaae9c1c605fc06a7dfb0db60603289f554271157cdc7d00732369b&=&format=webp&quality=lossless&width=361&height=465",
        color: Colors.green,
      ),
      CardData(
        text: "Сколько?",
        description: "Не мало",
        icon: Icons.monetization_on_outlined,
        imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1439853548799000667/image.png?ex=691eaa9d&is=691d591d&hm=9c472978d4b3ccd8ce441536ed28201db6696f7422ee66584a67fe7b8c435d10&=&format=webp&quality=lossless",
        color: Colors.orange,
      ),
      CardData(
        text: "Бу",
        description: "Бежит за бегающим гвоздем",
        imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1434071792678338601/maxresdefault.jpg?ex=691eb9ef&is=691d686f&hm=f022622bb72a9d7c8408ebc4c17adcf0b5e3b099685dc64b6984ba81e7250a45&=&format=webp&width=826&height=465",
        icon: Icons.hardware_rounded,
        color: Colors.purple,
      ),
      CardData(
        text: "Кепарик",
        description: "Бегающий гвоздь",
        imageUrl: "https://cdn.discordapp.com/attachments/633357388250087424/1433579660318474353/photo_2025-10-29_22-26-53.jpg?ex=691ee9d9&is=691d9859&hm=a922112082c0a0bc2d860d2c04726c5f473ec9ce4e4a76811a25e0bc8a9f3864",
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

