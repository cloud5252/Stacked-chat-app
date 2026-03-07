import 'package:flutter/material.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';

class LoginButton extends StatelessWidget {
  final String text;
  final void Function()? ontap;
  const LoginButton({required this.ontap, required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: greyColor,
        ),
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.symmetric(horizontal: 15),
        child: Center(
            child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
          ),
        )),
      ),
    );
  }
}
