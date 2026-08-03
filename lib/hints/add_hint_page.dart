import 'package:flutter/material.dart';
import '../utils/describe_card.dart';

class AddHintPage extends StatelessWidget {
  const AddHintPage({super.key});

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
                        textContent: "ChronoMap Projectにおける「できごと」とは、「いつ、どこで」の情報を備えた、単一のできごとを指します。例えば「平成の大合併」は単一のできごととはみなされません。登録は　「2001年1月21日、田無市と保谷市が合併、西東京市」となります。"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: CustomTextContainer(
                        textContent: "このアプリはChronoMapの簡易版であり、登録、閲覧ともにTokyoLogというタグ一つで行われます。複数のタグをつけたり、複数のタグで検索する場合は、web版をご利用ください。"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: CustomTextContainer(
                        textContent: "WHAT 　できごとの名称は50文字以内でお願いします。"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: CustomTextContainer(
                        textContent: "WHEN　年は必須項目です。月日がわからない場合は０を入力してください。ただし０で入力された場合、表示順が前後する可能性があります。"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: CustomTextContainer(
                        textContent: "Where 	「区市町村名」を一覧から選択します。詳細な地名、歴史的な地名の追加等もweb版でお願いします。区市町村内の特定の位置を登録する場合は、緯度経度を十進法で入力してください。未入力の場合は庁舎の所在地が自動で保存されます。"),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                    child: CustomTextContainer(
                        textContent: "緯度経度情報は、閲覧の「TokyoLog3D」及び姉妹アプリTokyoLog-Museumの空間表示に利用されます。"),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}