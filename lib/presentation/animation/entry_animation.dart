import 'package:flutter/cupertino.dart';

class EntryAnimation extends StatefulWidget {
  final Widget child;
  final Duration? duration;
  final AnimationType? animationType; // Made nullable
  final Duration delay;
  final String screenKey; // Unique key for each screen
  final bool? enableAnimation; // Made nullable

  EntryAnimation({
    required this.child,
    this.duration = const Duration(seconds: 0),
    this.animationType = AnimationType.jackInTheBox,
    this.delay = Duration.zero,
    required this.screenKey,
    this.enableAnimation = false,
  });

  @override
  _EntryAnimationState createState() => _EntryAnimationState();
}

enum AnimationType {
  fade,
  slideFromLeft,
  slideFromRight,
  slideFromTop,
  slideFromBottom,
  scale,
  rotate,
  easeIn,
  easeOut,
  bounce,
  flip,
  zoomIn,
  zoomOut,
  pulse,
  shake,
  swing,
  flash,
  wobble,
  rubberBand,
  lightSpeedIn,
  lightSpeedOut,
  hinge,
  rollIn,
  rollOut,
  jackInTheBox,
  zoomOutLeft,
  zoomOutRight,
  zoomOutUp,
  zoomOutDown,
  zoomInLeft,
  zoomInRight,
  zoomInUp,
  zoomInDown,
  bounceIn,
  bounceOut,
  fadeIn,
  fadeOut,
  fadeInLeft,
  fadeInRight,
  fadeInUp,
  fadeInDown,
  fadeOutLeft,
  fadeOutRight,
  fadeOutUp,
  fadeOutDown,
}

class _EntryAnimationState extends State<EntryAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _hasPlayed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    // Check if animation has already played for this screen
    _hasPlayed = _checkIfPlayed(widget.screenKey);

    if (widget.enableAnimation ?? true && !_hasPlayed) {
      if (widget.delay == Duration.zero) {
        _playAnimation();
      } else {
        Future.delayed(widget.delay, _playAnimation);
      }
    }
  }

  void _playAnimation() {
    if (mounted && !_hasPlayed && (widget.enableAnimation ?? true)) {
      _controller.forward().then((_) {
        if (mounted) {
          setState(() {
            _hasPlayed = true;
          });
          _markAsPlayed(widget.screenKey);
        }
      });
    }
  }

  bool _checkIfPlayed(String screenKey) {
    // Implement logic to check if animation has played for this screen
    // Here you can use shared preferences, database, or a simple in-memory map
    // In this example, using a static set to keep track of played screens
    return playedScreens.contains(screenKey);
  }

  void _markAsPlayed(String screenKey) {
    // Mark screen as played
    playedScreens.add(screenKey);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    switch (widget.animationType) {
      case AnimationType.fade:
      case AnimationType.easeIn:
      case AnimationType.easeOut:
      case AnimationType.bounce:
        _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
        break;
      case AnimationType.scale:
        _animation = Tween<double>(begin: 0.5, end: 1).animate(_controller);
        break;
      case AnimationType.rotate:
        _animation = Tween<double>(begin: -1, end: 0).animate(_controller);
        break;
      case AnimationType.slideFromLeft:
      case AnimationType.slideFromRight:
      case AnimationType.slideFromTop:
      case AnimationType.slideFromBottom:
        _animation = Tween<double>(begin: -1, end: 0).animate(_controller);
        break;
      case AnimationType.flip:
        _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
        break;
      case AnimationType.zoomIn:
      case AnimationType.zoomOut:
      case AnimationType.zoomOutLeft:
      case AnimationType.zoomOutRight:
      case AnimationType.zoomOutUp:
      case AnimationType.zoomOutDown:
      case AnimationType.zoomInLeft:
      case AnimationType.zoomInRight:
      case AnimationType.zoomInUp:
      case AnimationType.zoomInDown:
        _animation = Tween<double>(begin: 0.5, end: 1).animate(_controller);
        break;
      case AnimationType.pulse:
        _animation = Tween<double>(begin: 0.8, end: 1.2).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        );
        break;
      case AnimationType.shake:
        _animation = Tween<double>(begin: -10, end: 10).animate(
          CurvedAnimation(parent: _controller, curve: Curves.elasticIn),
        );
        break;
      case AnimationType.swing:
      case AnimationType.flash:
      case AnimationType.wobble:
      case AnimationType.rubberBand:
      case AnimationType.lightSpeedIn:
      case AnimationType.lightSpeedOut:
      case AnimationType.hinge:
      case AnimationType.rollIn:
      case AnimationType.rollOut:
      case AnimationType.jackInTheBox:
        _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
        break;
      case AnimationType.bounceIn:
      case AnimationType.bounceOut:
      case AnimationType.fadeIn:
      case AnimationType.fadeOut:
      case AnimationType.fadeInLeft:
      case AnimationType.fadeInRight:
      case AnimationType.fadeInUp:
      case AnimationType.fadeInDown:
      case AnimationType.fadeOutLeft:
      case AnimationType.fadeOutRight:
      case AnimationType.fadeOutUp:
      case AnimationType.fadeOutDown:
        _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
        break;
      default:
      // Handle null or undefined animationType
        _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
        break;
    }

    if (!_hasPlayed && (widget.enableAnimation ?? true)) {
      // Animation hasn't played yet, return AnimatedBuilder
      return AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          switch (widget.animationType) {
            case AnimationType.fade:
              return Opacity(opacity: _animation.value, child: widget.child);
            case AnimationType.slideFromLeft:
              return Transform.translate(
                offset: Offset(-200 * (1 - _animation.value), 0),
                child: widget.child,
              );
            case AnimationType.slideFromRight:
              return Transform.translate(
                offset: Offset(200 * (1 - _animation.value), 0),
                child: widget.child,
              );
            case AnimationType.slideFromTop:
              return Transform.translate(
                offset: Offset(0, -200 * (1 - _animation.value)),
                child: widget.child,
              );
            case AnimationType.slideFromBottom:
              return Transform.translate(
                offset: Offset(0, 200 * (1 - _animation.value)),
                child: widget.child,
              );
            case AnimationType.scale:
              return Transform.scale(scale: _animation.value, child: widget.child);
            case AnimationType.rotate:
              return Transform.rotate(angle: _animation.value * 2 * 3.14159, child: widget.child);
            case AnimationType.flip:
              return Transform(
                transform: Matrix4.rotationY(_animation.value * 3.14159),
                alignment: Alignment.center,
                child: widget.child,
              );
            case AnimationType.zoomIn:
              return Transform.scale(scale: _animation.value, child: widget.child);
            case AnimationType.zoomOut:
              return Transform.scale(scale: 1 - _animation.value, child: widget.child);
            case AnimationType.pulse:
              return Transform.scale(scale: _animation.value, child: widget.child);
            case AnimationType.shake:
              return Transform.translate(
                offset: Offset(_animation.value, 0),
                child: widget.child,
              );
            case AnimationType.swing:
              return Transform.rotate(angle: _animation.value * 0.1, child: widget.child);
            case AnimationType.flash:
              return Opacity(
                opacity: _animation.value > 0.5 ? 1 : 0,
                child: widget.child,
              );
            case AnimationType.wobble:
              return Transform.translate(
                offset: Offset(_animation.value * 10, 0),
                child: widget.child,
              );
            case AnimationType.rubberBand:
              return Transform.scale(
                scale: 1 + (_animation.value * 0.3),
                child: widget.child,
              );
            case AnimationType.lightSpeedIn:
              return Transform.translate(
                offset: Offset(_animation.value * 300, 0),
                child: widget.child,
              );
            case AnimationType.lightSpeedOut:
              return Transform.translate(
                offset: Offset(-_animation.value * 300, 0),
                child: widget.child,
              );
            case AnimationType.hinge:
              return Transform(
                transform: Matrix4.identity()
                  ..translate(_animation.value * 50, _animation.value * 50)
                  ..rotateZ(_animation.value * 3.14159),
                alignment: Alignment.topLeft,
                child: widget.child,
              );
            case AnimationType.rollIn:
              return Transform(
                transform: Matrix4.identity()
                  ..translate(_animation.value * 300, 0)
                  ..rotateZ(_animation.value * 3.14159),
                alignment: Alignment.center,
                child: widget.child,
              );
            case AnimationType.rollOut:
              return Transform(
                transform: Matrix4.identity()
                  ..translate(-_animation.value * 300, 0)
                  ..rotateZ(_animation.value * 3.14159),
                alignment: Alignment.center,
                child: widget.child,
              );
            case AnimationType.jackInTheBox:
              return Transform.scale(
                scale: _animation.value,
                child: widget.child,
              );
            case AnimationType.zoomOutLeft:
            case AnimationType.zoomOutRight:
            case AnimationType.zoomOutUp:
            case AnimationType.zoomOutDown:
            case AnimationType.zoomInLeft:
            case AnimationType.zoomInRight:
            case AnimationType.zoomInUp:
            case AnimationType.zoomInDown:
            case AnimationType.bounceIn:
            case AnimationType.bounceOut:
            case AnimationType.fadeIn:
            case AnimationType.fadeOut:
            case AnimationType.fadeInLeft:
            case AnimationType.fadeInRight:
            case AnimationType.fadeInUp:
            case AnimationType.fadeInDown:
            case AnimationType.fadeOutLeft:
            case AnimationType.fadeOutRight:
            case AnimationType.fadeOutUp:
            case AnimationType.fadeOutDown:
              return Opacity(opacity: _animation.value, child: widget.child);
            default:
              return widget.child;
          }
        },
      );
    } else {
      // Animation has already played or disabled, return the child directly
      return widget.child;
    }
  }
}

// Static set to keep track of screens where animation has played
Set<String> playedScreens = {};
