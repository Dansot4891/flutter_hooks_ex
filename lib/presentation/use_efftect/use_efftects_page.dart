import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_hooks_ex/presentation/use_state/use_state_page.dart';

class UseEfftectsPage extends HookWidget {
  UseEfftectsPage({super.key});

  int effectCount = 0;

  @override
  Widget build(BuildContext context) {
    
    final count = useState(0);
    useEffect(() {
      // 1. 처음 렌더링 될 때 실행
      // 2. effectCount의 값이 변경될 때 실행
      print('useEffect Function');
      return null;
    }, [effectCount]);
    print('build Function');
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text('Count: ${count.value}'),
            ElevatedButton(
              onPressed: () {
                count.value++;
                if(count.value % 3 == 0) {
                  effectCount++;
                }
              },
              child: const Text('Increment'),
            ),
          ],
        ),
      ),
    );
  }
}