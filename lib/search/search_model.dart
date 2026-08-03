import 'package:flutter/material.dart';
import 'package:tokyo_log/search/result_tab_top.dart';
import '../fetch/fetch_with_map.dart';
import 'package:acorn_client/acorn_client.dart';
import '../serverpod_client.dart';

class SearchModel extends ChangeNotifier {
  static const int tokyoLogDetailId = 1325;

  late final FetchWithMapRepository fetchWithMapRepository;

  SearchModel() {
    fetchWithMapRepository = FetchWithMapRepository();
  }

  List<Principal> listPrincipal = [];
  List<int> principalIds = [];
  Map<int, String> japaneseNamesByPrincipalId = {};
  List<Map<String, dynamic>> tokyoScatterData = [];

  Future<void> fetchTokyoLog() async {
    try {
      listPrincipal = await client.principal.getPrincipalByDetailIds(
        detailIds: const [tokyoLogDetailId],
      );
      principalIds = listPrincipal
          .map((principal) => principal.id)
          .whereType<int>()
          .toList();

      final japaneseList = await client.japanese.getJapaneseByPrincipalIds(
        principalIds: principalIds,
      );
      japaneseNamesByPrincipalId = {
        for (final japanese in japaneseList)
          japanese.principalId: japanese.japaneseName,
      };

      notifyListeners();
    } on Exception catch (e) {
      debugPrint('Failed to fetch TokyoLog: $e');
      rethrow;
    }
  }

  Future<void> fetchMapData(List<int> principalIds) async {
    await fetchWithMapRepository.fetchWithMap(keyNumbers: principalIds);

    tokyoScatterData = fetchWithMapRepository.listWithMap
        .where(
          (withMap) =>
              withMap.latitude >= 17.0 &&
              withMap.latitude <= 37.0 &&
              withMap.longitude >= 135.0 &&
              withMap.longitude <= 155.0 &&
              withMap.logarithm >= 650.0 &&
              withMap.logarithm <= 1450.0,
        )
        .map((withMap) {
          final japaneseName =
              japaneseNamesByPrincipalId[withMap.principalId] ?? '日本語名未登録';

          return {
            'value': [
              withMap.longitude - 145.0,
              withMap.latitude - 27.0,
              (withMap.logarithm - 1050.0) / 40.0,
            ],
            'name': japaneseName,
            'longitude': withMap.longitude,
            'latitude': withMap.latitude,
            'logarithm': withMap.logarithm,
          };
        })
        .toList();
  }

  Future<void> showResult(BuildContext context) async {
    await fetchTokyoLog();
    if (!context.mounted) return;
    await fetchMapData(principalIds);

    if (!context.mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultTabTop(
          listPrincipal: listPrincipal,
          principalIds: principalIds,
          japaneseNamesByPrincipalId: japaneseNamesByPrincipalId,
          tokyoScatterData: tokyoScatterData,
        ),
      ),
    );
  }
}
