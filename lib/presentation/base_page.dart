import 'package:flutter/material.dart';
import 'package:flutter_hooks_ex/presentation/use_animation_controller&use_effect/page/use_animation_controller_page.dart';
import 'package:flutter_hooks_ex/presentation/use_efftect/use_efftects_page.dart';
import 'package:flutter_hooks_ex/presentation/useTextEditingController&use_listenable/use_listenable_page.dart';
import 'package:flutter_hooks_ex/presentation/use_state/use_state_page.dart';

class BasePage extends StatelessWidget {
  const BasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => UseEfftectsPage()));
                    },
                    child: const Text('UseEfftectsPage'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const UseStatePage()));
                    },
                    child: const Text('UseStatePage'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const UseListenablePage()));
                    },
                    child: const Text('UseListenablePage'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const UseAnimationPage()));
                    },
                    child: const Text('UseAnimationPage'),
                  ),
                ],
              ),
        ),
      ),
    );
  }
}