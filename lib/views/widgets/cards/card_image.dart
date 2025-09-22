import 'package:flutter/material.dart';

class CardImage extends StatelessWidget {
  String name;
  String title;
  String? description;
  CardImage({
    super.key,
    required this.name,
    required this.title,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    const double borderRadius = 30.0;

    double titleFontSize = 63;
    double descriptionFontSize = 24;

    if (size.width < 1047) {
      titleFontSize = 40;
      descriptionFontSize = 20;
    }

    if (size.width < 739) {
      titleFontSize = 30;
      descriptionFontSize = 15;
    }

    if (size.width < 485) {
      titleFontSize = 20;
      descriptionFontSize = 10;
    }

    return Container(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
      child: Card(
        color: Colors.white,
        semanticContainer: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        elevation: 10.0,
        child: Column(
          children: <Widget>[
            Stack(
              children: [
                SizedBox(
                  height: size.height * 0.42,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(borderRadius),
                      topRight: Radius.circular(borderRadius),
                    ),
                    child: Image.asset(
                      name,
                      fit: size.width <= 913 ? BoxFit.cover : BoxFit.fitWidth,
                      width: size.width,
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.black38,
                        // borderRadius: BorderRadius.only(
                        //   bottomLeft: const Radius.circular(10.0),
                        //   bottomRight: const Radius.circular(10.0),
                        // ),
                      ),
                      width: size.width,
                      padding: const EdgeInsets.only(
                        top: 7.0,
                        bottom: 7.0,
                        left: 20,
                      ),
                      child: Text(
                        title,
                        textAlign: TextAlign.left,
                        overflow: TextOverflow.clip,
                        maxLines: 3,
                        style: TextStyle(
                          shadows: const [
                            Shadow(
                              blurRadius: 10.0,
                              color: Colors.black,
                              offset: Offset(-5.0, 5.0),
                            ),
                          ],
                          color: Theme.of(context).colorScheme.primary,
                          fontSize: titleFontSize,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Frutiger Lt Std',
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(30.0),
                child: Text(
                  description!,
                  textAlign: TextAlign.start,
                  overflow: TextOverflow.clip,
                  maxLines: 10,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: descriptionFontSize,
                    fontFamily: 'Frutiger Lt Std',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
