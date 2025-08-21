import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';


/// 스켈레톤 위젯에 사용되는 위젯
class ShimmerBox extends BaseAnimation {
  final double? width;
  final double? height;
  final double? borderRadius;
  final Color? baseColor;
  final Color? highlightColor;
  final Widget? child;

  const ShimmerBox({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.baseColor,
    this.highlightColor,
    this.child,
  });

  /// 애니메이션 빌드
  @override
  Widget buildAnimation(Animation<double> animation) {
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

  /// 애니메이션 관리
  @override
  void animate(AnimationController controller) {
    controller.repeat();
  }

  /// 애니메이션 생성
  @override
  Animation<double> animation(AnimationController controller) {
    return Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );
  }
}



abstract class BaseAnimation extends HookWidget {
  const BaseAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
        useAnimationController(duration: const Duration(milliseconds: 300));

    useEffect(() {
      animate(controller);
      return null;
    }, [controller]);
    return buildAnimation(animation(controller));
  }

  @protected
  Animation<double> animation(AnimationController controller);

  @protected
  void animate(AnimationController controller);

  @protected
  Widget buildAnimation(Animation<double> animation) {
    return const Placeholder();
  }
}
