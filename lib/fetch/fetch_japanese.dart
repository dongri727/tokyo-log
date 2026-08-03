import 'package:acorn_client/acorn_client.dart';
import 'package:flutter/material.dart';
import '../../serverpod_client.dart';

class FetchJapaneseRepository with ChangeNotifier {
  List<Japanese> japaneseList = [];

  Future<void> fetchAllJapaneseNames() async {
    try {
      japaneseList = await client.japanese.getAllJapaneseNames();
      debugPrint('Fetched Japanese names: ${japaneseList.length} items');
    } catch (e) {
      debugPrint('Failed to fetch Japanese names: $e');
    }
    notifyListeners();
  }

  String getJapaneseName(int principalId) {
    debugPrint('Looking for principalId: $principalId');
    var japanese = japaneseList.firstWhere(
      (item) => item.principalId == principalId,
      orElse: () => Japanese(principalId: principalId, japaneseName: '日本語名未登録'),
    );
    return japanese.japaneseName;
  }
}
