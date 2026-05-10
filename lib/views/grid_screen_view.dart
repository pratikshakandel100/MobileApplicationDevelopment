import 'package:assignment4/core/presentation/learner_icons.dart';
import 'package:flutter/material.dart';

class GridScreenView extends StatefulWidget {
  const GridScreenView({super.key});

  @override
  State<GridScreenView> createState() => _GridScreenViewState();
}

class _GridScreenViewState extends State<GridScreenView> {
  @override
  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: const Text("Grid View Screen")),
    body: GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // 3 columns
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: 9, // Number of items you want to show
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.grey[200], // Background color while loading),
        ),
            child: LearnerIcons.RoomImage,
        );
      },
    ),
  );
}
}
