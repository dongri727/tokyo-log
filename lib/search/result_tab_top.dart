import 'package:acorn_client/acorn_client.dart';
import 'package:flutter/material.dart';
import '../../index.dart';
import '../../utils/navi_button.dart';
import '../utils/theme.dart';
import 'classic_view.dart';
import 'pacific.dart';

class ResultTabTop extends StatelessWidget {
  final List<Principal> listPrincipal;
  final List<int>? principalIds;
  final Map<int, String> japaneseNamesByPrincipalId;
  final List<Map<String, dynamic>> tokyoScatterData;

  const ResultTabTop({
    super.key,
    required this.listPrincipal,
    this.principalIds,
    required this.japaneseNamesByPrincipalId,
    required this.tokyoScatterData,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: const NavigationButton(
            destinationPage: IndexPage(),
            buttonText: 'INDEX',
          ),
          leadingWidth: 100,
          title: Text(
            'Result View',
            style: TokyoLogTheme.textTheme.headlineMedium,
          ),
          actions: [
            IconButton(
              onPressed: () {
                /*                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const MiniMoonHint()));*/
              },
              icon: const Icon(Icons.question_mark, color: Colors.blue),
            ),
          ],
          bottom: TabBar(
            labelStyle: TokyoLogTheme.textTheme.headlineMedium?.copyWith(
              fontSize: screenWidth < 600 ? 16 : 30,
            ),
            indicatorColor: Colors.yellow,
            tabs: const [
              Tab(text: "CLASSIC"),
              Tab(text: "TOKYO 3D"),
            ],
          ),
        ),
        body: TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          children: [
            ClassicViewPage(
              listPrincipal: listPrincipal,
              principalIds: principalIds,
              japaneseNamesByPrincipalId: japaneseNamesByPrincipalId,
            ),
            Pacific(scatterData: tokyoScatterData),
          ],
        ),
      ),
    );
  }
}
