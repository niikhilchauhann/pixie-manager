import 'package:flutter/material.dart';
import 'RecentWork.dart';

import '../constants.dart';

class RecentWorkSection extends StatelessWidget {
  const RecentWorkSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SizedBox(
        width: 1000,
        child: Center(
          child: Wrap(
            spacing: 32,
            runSpacing: 32,
            children: List.generate(
              recentWorks.length,
              (index) => RecentWorkCard(index: index, press: () {}),
            ),
          ),
        ),
      ),
    );
  }
}

class RecentWorkCard extends StatefulWidget {
  const RecentWorkCard({
    Key? key,
    required this.index,
    required this.press,
  }) : super(key: key);

  final int index;
  final VoidCallback press;

  @override
  _RecentWorkCardState createState() => _RecentWorkCardState();
}

class _RecentWorkCardState extends State<RecentWorkCard> {
  bool isHover = false;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      // onTap: widget.press,
      onHover: (value) {
        setState(() {
          isHover = value;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        // constraints: BoxConstraints(maxHeight: 250),
        height: 280,
        width: 480,
        // width: 540,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [if (isHover) kDefaultCardShadow],
        ),
        child: Row(
          children: [
            const SizedBox(width: 4),
            Expanded(
              child: Image.asset(recentWorks[widget.index].image, height: 225),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 12, right: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(recentWorks[widget.index].category,
                        style: const TextStyle(fontSize: 13)),
                    const SizedBox(height: kDefaultPadding / 2.25),
                    Text(
                      recentWorks[widget.index].title,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: kDefaultPadding / 2),
                    Text(
                      recentWorks[widget.index].desc,
                      style: const TextStyle(fontSize: 13),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
