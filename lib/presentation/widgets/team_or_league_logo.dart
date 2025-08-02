import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class TeamOrLeagueLogo extends StatelessWidget {
  final String image;
  const TeamOrLeagueLogo({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: image,
      height: 25,
      errorWidget: (context, url, error) => Icon(Icons.error),
      placeholder:
          (context, url) => CircularProgressIndicator(
            color: Colors.white,
            strokeWidth: 1,
            value: 1,
          ),
    );
  }
}
