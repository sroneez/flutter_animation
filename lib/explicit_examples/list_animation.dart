import 'package:flutter/material.dart';

class ListAnimation extends StatefulWidget {
  const ListAnimation({super.key});

  @override
  State<ListAnimation> createState() => _ListAnimationState();
}

class _ListAnimationState extends State<ListAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  // late Animation<Offset> slideAnimation;
  List<Animation<Offset>> slideAnimations = [];
  final int itemCount = 5;

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1000),
    );
    // slideAnimation = Tween(
    //   begin: Offset(-1, 0),
    //   end: Offset.zero,
    // ).animate(controller);
    slideAnimations = List.generate(
      itemCount,
      (index) => Tween(begin: Offset(-1, 0), end: Offset.zero).animate(
        CurvedAnimation(
          parent: controller,
          curve: Interval(index * (1 / itemCount), 1),
        ),
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Animation')),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return SlideTransition(
            position: slideAnimations[index],
            child: ListTile(
              title: Text('Hello World, Rivaan. ${index.toString()}'),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if(controller.isCompleted){
            controller.reverse();
          }else{
            controller.forward();
          }
        },
        child: const Icon(Icons.done),
      ),
    );
  }
}
