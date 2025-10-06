import 'package:flutter/material.dart';

import '../constants.dart';

class CustomCircularImage extends StatelessWidget {
  const CustomCircularImage({
    Key? key,
    this.imageUrl,
  }) : super(key: key);

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
      ),
      child: Image.network(
        imageUrl ?? AppConstants.detaultImageUrl,
        width: 40,
        height: 40,
        // fit: BoxFit.contain,
      ),
    );
  }
}
