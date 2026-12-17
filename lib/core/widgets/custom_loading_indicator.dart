import 'package:flutter/material.dart';

class CustomLoadingIndicator extends StatefulWidget {
  const new({super.key,required this.child});
  final Widget child;

  @override
  State<CustomLoadingIndicator> createState() => _CustomLoadingIndicatorState();
}

class _CustomLoadingIndicatorState extends State<CustomLoadingIndicator> with SingleTickerProviderStateMixin {

  late Animation animation;
  late AnimationController animationController;
  @override
  void initState() {
    animationController = AnimationController(vsync: this);
    animation = Tween<double>(begin: .2, end: .8).animate(animationController);
    animationController.addListener((){
      setState(() {
        
      });
    });
    animationController.repeat(reverse: true);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {

    return Opacity(opacity: animation.value,
    child: widget.child,
    );
  }
}