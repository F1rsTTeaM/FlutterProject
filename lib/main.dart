import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

    @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple ),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: "Ладягин П.Д. ПИбд-33"),
    );
  }
}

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
        body: MyWidget(),
      );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context){
    final data = [
      _CardData(
          text: "Huh",
          description: "description",
          imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1439328222532599930/image.png?ex=691ebb9d&is=691d6a1d&hm=fb9d5188ff4aab5790c052493dc664dac5d363240f93786169167b96a4eda5ef&=&format=webp&quality=lossless",
          icon: Icons.question_mark,
          color: Colors.blue,
      ),
      _CardData(
          text: "Yuppy",
          description: "123",
          icon: Icons.accessibility_new_sharp,
          imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1440321354959163392/Uraaaa.png?ex=691f0cca&is=691dbb4a&hm=9064ff2f1dde4d6aee2688f70308ea85713b57a482a98d0eb695b89890bcae4b&=&format=webp&quality=lossless&width=603&height=569",
          color: Colors.cyan,
      ),
      _CardData(
          text: "Good morning",
          description: "Vietnam",
          icon: Icons.sunny,
          imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1439883017123528724/2000_.png?ex=691ec60f&is=691d748f&hm=111fe56caaaae9c1c605fc06a7dfb0db60603289f554271157cdc7d00732369b&=&format=webp&quality=lossless&width=361&height=465",
          color: Colors.green,
      ),
      _CardData(
          text: "Сколько?",
          description: "Не мало",
          icon: Icons.monetization_on_outlined,
          imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1439853548799000667/image.png?ex=691eaa9d&is=691d591d&hm=9c472978d4b3ccd8ce441536ed28201db6696f7422ee66584a67fe7b8c435d10&=&format=webp&quality=lossless",
          color: Colors.orange,
      ),
      _CardData(
        text: "Бу",
        description: "Бежит за бегающим гвоздем",
        imageUrl: "https://media.discordapp.net/attachments/633357388250087424/1434071792678338601/maxresdefault.jpg?ex=691eb9ef&is=691d686f&hm=f022622bb72a9d7c8408ebc4c17adcf0b5e3b099685dc64b6984ba81e7250a45&=&format=webp&width=826&height=465",
        icon: Icons.hardware_rounded,
        color: Colors.purple,
      ),
      _CardData(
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
            children: data.map((e) => _Card.fromData(e)).toList(),
          ),
        ),
      ),
    );
  }
}

class _Card extends StatefulWidget {
  final String text;
  final IconData icon;
  final String description;
  final String? imageUrl;
  final Color color;

  const _Card({
        required this.text,
        required this.icon,
        required this.description,
        required this.imageUrl,
        required this.color,
      });

  factory _Card.fromData(_CardData data) => _Card(
    text: data.text,
    description: data.description,
    icon: data.icon,
    imageUrl: data.imageUrl,
    color: data.color,
  );

  @override
  State<_Card> createState() => _CardState();
}

class _CardState extends State<_Card> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      child:

          Container(
            margin: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: widget.color.withOpacity(0.3),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: widget.color.withOpacity(0.3),
                  spreadRadius: 2,
                  offset: Offset(0, 4),
                  blurRadius: 12,
                )
              ],
            ),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(18),
                      topLeft: Radius.circular(18)
                    ),
                    child: SizedBox(
                      height: 120,
                      width: 120,
                      child: Image.network(
                        widget.imageUrl ?? '',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Placeholder(),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(widget.icon, color: widget.color, size: 24),
                              const SizedBox(width: 8),
                              Text(
                                widget.text,
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: widget.color,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.description,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey.shade700,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),


                  Container(
                    margin: EdgeInsets.only(right: 5.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 8.0),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isLiked = !isLiked;
                              });
                            },
                              child: AnimatedSwitcher(
                                duration: Duration(milliseconds: 300),
                                child: isLiked
                                    ? Icon(
                                        Icons.favorite,
                                        color: Colors.redAccent,
                                        key: ValueKey<int>(0),
                                      )
                                    : Icon(
                                        Icons.favorite_border,
                                        key: ValueKey<int>(1),
                                      ),
                              ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
    );
  }
}

class _CardData {
  final String text;
  final String description;
  final IconData icon;
  final String? imageUrl;
  final Color color;

  _CardData({
    required this.text,
    required this.description,
    required this.icon,
    required this.imageUrl,
    required this.color,
  });
}
