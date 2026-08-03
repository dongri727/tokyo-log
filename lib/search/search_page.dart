import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../hints/search_hint_page.dart';
import '../utils/tff_format.dart';
import 'search_model.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SearchModel>(
      create: (_) => SearchModel(),
      child: Consumer<SearchModel>(
        builder: (_, model, child) {
          return Scaffold(
            appBar: AppBar(
              title: Text("閲覧"),
              actions: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SearchHintPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.question_mark, color: Colors.blue),
                ),
              ],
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
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
                  child: Column(
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(20.0),
                        child: HintText(
                          hintText:
                              "このアプリはChronoMap DataBaseにおいてTokyoLogにタグ付けされたデータを全件表示します。",
                          fontSize: 18,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: HintText(
                          hintText: '複数タグによる詳細検索をご希望の方はweb版をご利用ください。',
                          fontSize: 18,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: HintText(
                          hintText:
                              'また3D空間での探索モードをご希望の方は、TokyoLog-Parkをご利用ください。',
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            floatingActionButton: Padding(
              padding: const EdgeInsets.all(8.0),
              child: FloatingActionButton.extended(
                label: const Text('閲覧する'),
                onPressed: () {
                  model.showResult(context);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
