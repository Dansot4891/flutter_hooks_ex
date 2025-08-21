import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

// 값이 변경되면 전체가 리빌드됨
class UseStatePage extends HookWidget {
  const UseStatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final count = useState(0);
    print('count: ${count.value}');
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text('Count: ${count.value}'),
            ElevatedButton(
              onPressed: () {
                count.value++;
              },
              child: const Text('Increment'),
            ),
          ],
        ),
      ),
    );
  }
}