import 'package:flutter/material.dart';
import '../utils/describe_card.dart';


class ScalableHintPage extends StatelessWidget {
  const ScalableHintPage({super.key});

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
                        textContent: "これはChronoMapProjectのWhenWhereWhat Databaseに登録されている東京関連の事象を伸縮可能な時間軸ニプロつとして表示するページです。データを登録すると、リアルタイムで反映されます。"),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: CustomTextContainer(
                        textContent: "手順１	データ取得のために、必ずGETボタンを押してください。"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: CustomTextContainer(
                        textContent: "手順2	下部の六つの選択肢は、初期表示の領域を選択します。いずれを選んでも、表示後にスクロールやピンチイン・アウトで、全領域を見ることができます。"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: CustomTextContainer(
                        textContent: "2100年を起点とする対数時間軸を設定し、上から下２時台が流れます。事象は時間軸に固定されているので、近接して起こった事象は近くに、時間を経て起こった事象は遠くに表示されます。ズームインすると、同時代の詳細が表示され、zoomアウトすると、長い時代を概観することができます。"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: CustomTextContainer(
                        textContent: "プロット位置が間違っている事象を見つけた場合は、以下にご連絡ください。"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: const CustomTextContainer(
                      textContent: "ecole.la.porte@gmail.com",
                    ),
                  )
                ],
              ),
            ),
          ),
        ));
  }
}