import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/constants.dart';

class SimpleImageSlider extends StatefulWidget {
  const SimpleImageSlider({super.key});

  @override
  State<SimpleImageSlider> createState() => _SimpleImageSliderState();
}

class _SimpleImageSliderState extends State<SimpleImageSlider> {
  final PageController _controller = PageController();
  int _current = 0;
  Timer? _timer;

  final List<String> imageUrls = [
    "https://picsum.photos/id/1011/800/400",
    "https://picsum.photos/id/1025/800/400",
    "https://picsum.photos/id/1043/800/400",
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_controller.hasClients) {
        int next = (_current + 1) % imageUrls.length;
        _controller.animateToPage(
          next,
          duration: const Duration(seconds: 1),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 140,
          child: PageView.builder(
            controller: _controller,
            itemCount: imageUrls.length,
            onPageChanged: (i) => setState(() => _current = i),
            itemBuilder: (_, i) {
              return AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(imageUrls[i], fit: BoxFit.cover),
                    ),
                  );
                },
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(imageUrls.length, (i) {
            final bool isActive = _current == i;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 2,
              width: isActive ? 50 : 20,
              decoration: BoxDecoration(
                color: isActive ? kPrimaryColor : Colors.grey.shade400,
                borderRadius: BorderRadius.circular(50),
              ),
            );
          }),
        ),
      ],
    );
  }
}
