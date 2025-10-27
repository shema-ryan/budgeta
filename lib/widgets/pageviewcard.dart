import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PageViewCard extends StatelessWidget {
  final String header;
  final String footer;
  final String imageUrl;
  const PageViewCard({
    super.key,
    required this.header,
    required this.footer,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
       AutoSizeText(header , style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),),
       SizedBox(height: height * 0.4, child: SvgPicture.asset(imageUrl)),
       AutoSizeText(footer),
      ],
    );
  }
}