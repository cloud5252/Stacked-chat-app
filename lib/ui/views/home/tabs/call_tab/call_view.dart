import 'package:flutter/material.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';

class CallView extends StatelessWidget {
  const CallView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: backgroundDartMode,
      child: Center(
        child: Text(
          'calls Coming Soon!',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
