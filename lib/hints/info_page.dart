import 'package:flutter/material.dart';
import '../utils/describe_card.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Information')),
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
                const Padding(
                  padding: EdgeInsets.only(top: 38),
                  child: CustomTextContainer(
                    textContent:
                        "これはChronoMap Projectのうち、Tokyo Logに関するデータの入出力に特化したアプリです。ChronoMap Projectとは、宇宙の始原から終わりなき「今」に至る、全ての歴史的事象を、分野にかかわらず対象とするデータベースです。「いつ」だけでなく、「どこで」を必須項目とし、時間的距離、空間的距離を正しく表示することを目指します。",
                  ),
                ),
                LaunchUrlContainer(
                  textContent: "web版　ChronoMap When-Where-What Database",
                  url: 'https://chronomap.serverpod.space',
                ),
                LaunchUrlContainer(
                  textContent: "web版　Chrono-Spatial Museum",
                  url: 'https://chrono-spatial-museum.web.app',
                ),
                LaunchUrlContainer(
                  textContent: "ChronoMap on YouTube",
                  url: 'https://www.youtube.com/@laporte_academy',
                ),
                CustomTextContainer(
                  textContent:
                      "このアプリは、あなたのどんな個人情報も一切取得しませんし、あなたのデバイス中の情報を追跡・利用することもありません",
                ),
                CustomTextContainer(
                  textContent:
                      "あなたが登録してくださったデータがあなたと紐付けられることはありません。あなたが何を登録し、何を検索したかについて、記録は一切残りません。",
                ),
                CustomTextContainer(
                  textContent:
                      "ChronoMap 及び　TokyoLogの趣旨に反する情報は、運営者が以下の対応を取ります。\n"
                      "1, 修正\n"
                      "2, 閲覧停止（将来公開される可能性あり）\n"
                      "3, 削除",
                ),
                CustomTextContainer(
                  textContent:
                      "登録いただいた情報は公共財として扱われ、登録したあなた自身でも削除することはできません。個人情報等を書き込まないようご注意ください。誤って登録した情報を削除したい場合、また、削除すべきと思われる情報を見つけた場合は、下記までご連絡ください。",
                ),
                CustomTextContainer(
                  textContent:
                      "ChronoMap Projectにご参加いただける方を求めています。Flutter, Serverpod, PostgreSQL, Unity等を扱えるエンジニアをはじめ、データの入力・確認・修正等にご協力いただける方は、下記までご連絡ください。",
                ),
                const CustomTextContainer(
                  textContent: 'ecole.la.porte@gmail.com',
                ),
                const LaunchUrlContainer(
                  textContent: 'Ecole la Porte Privacy Policy',
                  url:
                      'https://laporte727.github.io/ecole.la.porte/tokyolog.html',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
