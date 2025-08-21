import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// 스켈레톤 위젯에 사용되는 위젯
class UseAnimationWidget extends HookWidget {
  final double? width;
  final double? height;
  final double? borderRadius;
  final Color? baseColor;
  final Color? highlightColor;
  final Widget? child;

  const UseAnimationWidget({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.baseColor,
    this.highlightColor,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final controller = useAnimationController(duration: const Duration(milliseconds: 1500));
    final animation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );

    useEffect(() {
      controller.repeat();
      // cleanup 함수 - 위젯이 dispose될 때 실행됨
      return () {
        print('UseAnimationWidget dispose');
      };
    }, [controller]);

    print('UseAnimationWidget build');

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: borderRadius != null
                ? BorderRadius.circular(borderRadius!)
                : null,
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              stops: [
                (animation.value - 1).clamp(0.0, 1.0),
                animation.value.clamp(0.0, 1.0),
                (animation.value + 1).clamp(0.0, 1.0),
              ],
              colors: [
                baseColor ?? Colors.grey[200]!,
                highlightColor ?? Colors.grey[100]!.withValues(alpha: 0.5),
                baseColor ?? Colors.grey[200]!,
              ],
            ),
          ),
          child: child,
        );
      },
    );
  }
}