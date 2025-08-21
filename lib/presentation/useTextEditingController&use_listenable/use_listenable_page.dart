import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class UseListenablePage extends HookWidget {
  const UseListenablePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textController = useTextEditingController();
    useListenable(textController);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text(textController.text),
            TextField(
              controller: textController,
            ),
          ],
        ),
      ),
    );
  }
}