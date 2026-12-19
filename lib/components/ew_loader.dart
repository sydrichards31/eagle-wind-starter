import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWLoader extends StatelessWidget {
  final EWProgressIndicatorStyle progressIndicatorStyle;
  final Color indicatorColor;
  final Color? trackColor;
  final double? value;

  const EWLoader._({
    super.key,
    required this.progressIndicatorStyle,
    required this.indicatorColor,
    required this.trackColor,
    this.value,
  });

  factory EWLoader.circular({Key? key, double? value}) => EWLoader._(
    key: key,
    progressIndicatorStyle: EWProgressIndicatorStyle.circular,
    indicatorColor: ColorPalette.primary.shade300,
    trackColor: null,
    value: value,
  );

  factory EWLoader.linear({Key? key, double? value}) => EWLoader._(
    key: key,
    progressIndicatorStyle: EWProgressIndicatorStyle.linear,
    indicatorColor: ColorPalette.primary.shade300,
    trackColor: ColorPalette.primary.shade100,
    value: value,
  );

  factory EWLoader.dots({Key? key}) => EWLoader._(
    key: key,
    progressIndicatorStyle: EWProgressIndicatorStyle.dots,
    indicatorColor: ColorPalette.gunmetal.shade200,
    trackColor: null,
  );

  @override
  Widget build(BuildContext context) {
    switch (progressIndicatorStyle) {
      case EWProgressIndicatorStyle.circular:
        return CircularProgressIndicator(value: value, color: indicatorColor);
      case EWProgressIndicatorStyle.linear:
        return LinearProgressIndicator(
          value: value,
          color: indicatorColor,
          backgroundColor: trackColor,
        );
      case EWProgressIndicatorStyle.dots:
        return _DotsLoader(color: indicatorColor);
    }
  }
}

enum EWProgressIndicatorStyle { circular, linear, dots }

class _DotsLoader extends StatefulWidget {
  final Color color;
  const _DotsLoader({required this.color});

  @override
  State<_DotsLoader> createState() => _DotsLoaderState();
}

class _DotsLoaderState extends State<_DotsLoader>
    with TickerProviderStateMixin {
  final double dotSize = 6;
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(3, (i) {
      return AnimationController(
        duration: const Duration(milliseconds: 400),
        vsync: this,
      );
    });

    _animations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0.0,
        end: -dotSize / 2,
      ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));
    }).toList();

    // Stagger the animations with delayed .repeat()
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 150), () {
        if (mounted) _controllers[i].repeat(reverse: true);
      });
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: dotSize * 2,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (index) {
          return AnimatedBuilder(
            animation: _animations[index],
            builder: (_, child) {
              return Transform.translate(
                offset: Offset(0, _animations[index].value),
                child: child,
              );
            },
            child: Container(
              width: dotSize,
              height: dotSize,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                color: widget.color,
                shape: BoxShape.circle,
              ),
            ),
          );
        }),
      ),
    );
  }
}
