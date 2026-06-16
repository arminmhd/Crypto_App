import 'package:flutter/material.dart';

class CoinHeader extends StatelessWidget {
  const CoinHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        IconButton(onPressed: () {}, icon: Icon(Icons.star_border_outlined)),
      ],
    );
  }
}
