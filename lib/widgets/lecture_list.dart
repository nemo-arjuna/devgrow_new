import 'package:flutter/material.dart';
import 'lecture_card.dart';

class LectureList extends StatelessWidget {
  final List<Map<String, dynamic>> lectures;
  final Function(int) onLectureTap;

  const LectureList({
    super.key,
    required this.lectures,
    required this.onLectureTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Lectures',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('View All'),
              ),
            ],
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: lectures.length,
          itemBuilder: (context, index) {
            final lecture = lectures[index];
            return LectureCard(
              title: lecture['title'],
              description: lecture['description'],
              isCompleted: lecture['isCompleted'],
              onTap: () => onLectureTap(index),
            );
          },
        ),
      ],
    );
  }
}