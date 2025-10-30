import 'package:flutter/material.dart';

class ImageCard extends StatelessWidget {
  final String title;
  final Widget image;
  final VoidCallback? onTap;
  final double aspect;

  const ImageCard({
    super.key,
    required this.title,
    required this.image,
    this.onTap,
    this.aspect = 200 / 125,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: Color(0xFFF1F1F1), width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              child: AspectRatio(
                aspectRatio: aspect,
                child: SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    clipBehavior: Clip.hardEdge,
                    child: image,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
              child: Center(
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 11),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
