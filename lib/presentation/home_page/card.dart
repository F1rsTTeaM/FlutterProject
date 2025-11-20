part of 'home_page.dart';

typedef OnLikeCallback = void Function(String title, bool isLiked)?;

class _Card extends StatefulWidget {
  final String text;
  final IconData icon;
  final String description;
  final String? imageUrl;
  final Color color;
  final OnLikeCallback onLike;
  final VoidCallback? onTap;

  const _Card({
    required this.text,
    required this.icon,
    required this.description,
    required this.imageUrl,
    required this.color,
    this.onLike,
    this.onTap,
  });

  factory _Card.fromData(CardData data, {OnLikeCallback onLike, VoidCallback? onTap}) => _Card(
    text: data.text,
    description: data.description,
    icon: data.icon,
    imageUrl: data.imageUrl,
    color: data.color,
    onLike: onLike,
    onTap: onTap,
  );

  @override
  State<_Card> createState() => _CardState();
}

class _CardState extends State<_Card> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        child:
        Container(
          margin: EdgeInsets.all(16),
          constraints: BoxConstraints(minHeight: 140),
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
                              widget.onLike?.call(widget.text, isLiked);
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
      ),
    );
  }
}



