import 'package:flutter/material.dart';
import 'package:flutter_hooks_ex/presentation/use_animation_controller&use_effect/widget/use_animation_widget.dart';

class UseAnimationPage extends StatelessWidget {
  const UseAnimationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UseAnimationPage'),
        
      ),
      body: SafeArea(
        child: Column(
          children: [
            UseAnimationWidget(
              width: 100,
              height: 100,
              baseColor: Colors.grey[200],
              highlightColor: Colors.grey[100],
            ),
            UseAnimationWidget(
              width: 100,
              height: 100,
              baseColor: Colors.grey[200],
              highlightColor: Colors.grey[100],
            ),
            UseAnimationWidget(
              width: 100,
              height: 100,
              baseColor: Colors.grey[200],
              highlightColor: Colors.grey[100],
            ),
            UseAnimationWidget(
              width: 100,
              height: 100,
              baseColor: Colors.grey[200],
              highlightColor: Colors.grey[100],
            ),
          ],
        ),
      ),
    );
  }
}