import 'package:flutter/material.dart';

import '../utils/describe_card.dart';

class SearchHintPage extends StatelessWidget {
  const SearchHintPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Hints'),
        ),
        body: Container(
          constraints: const BoxConstraints.expand(),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/background.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: SingleChildScrollView(
            child: Center(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 50, 50, 0),
                    child: CustomTextContainer(
                        textContent: "閲覧画面は２種類あります。"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: CustomTextContainer(
                        textContent: "CLASSIC　年月日、事象名、地名が並記された普通の年表です。古い時代（上）から新しい時代（した）に時系列に並んでいます。"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: CustomTextContainer(
                        textContent: "TOKYO 3D  XY 平面を地理座標、Z方向を時間軸とする三次元表示です。360°回転できます。"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: CustomTextContainer(
                        textContent: "TOKYO3Dは三次元空間を「外から眺める」表示です。「中を歩いて探索したい」場合は、Unity版をご利用ください。"),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}