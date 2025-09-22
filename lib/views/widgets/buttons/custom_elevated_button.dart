import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final Function? onPressed;
  final String texto;
  final Color? color;
  final Widget? iconWidget;
  const CustomElevatedButton({
    super.key,
    this.onPressed,
    this.texto = "Click aquí",
    this.color,
    this.iconWidget,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SizedBox(
      width: double.infinity,
      // height: size.height * 0.07,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 7.0,
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
        ),
        onPressed: () => onPressed!(),
        child: Container(
          width: size.width * 0.8,
          // height: size.height * 0.07,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              iconWidget != null ? iconWidget! : Container(),
              iconWidget != null ? const SizedBox(width: 10) : Container(),
              Text(
                texto,
                style: const TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        // child: Row(
        //   children: [
        //     iconWidget != null ? iconWidget! : Container(),
        //     iconWidget != null
        //         ? const SizedBox(
        //             width: 10,
        //           )
        //         : Container(),
        //     Expanded(
        //       child: Text(
        //         texto,
        //         style: const TextStyle(
        //             fontSize: 20.0,
        //             fontWeight: FontWeight.bold,
        //             color: Colors.white),
        //       ),
        //     ),
        //   ],
        // ),
      ),
    );
  }
}
