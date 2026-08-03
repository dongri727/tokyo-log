import 'package:acorn_client/acorn_client.dart';
import 'package:flutter/material.dart';
import 'serverpod_client.dart';

class DataRepository with ChangeNotifier {
  List<Japanese> japaneseList = [];

  Future<void> fetchAllJapaneseNames() async {
    try {
      japaneseList = await client.japanese.getAllJapaneseNames();
    } catch (e) {
      debugPrint('Failed to fetch Japanese names: $e');
    }
    notifyListeners();
  }

  String getJapaneseName(int principalId) {
    var japanese = japaneseList.firstWhere(
      (item) => item.principalId == principalId,
      orElse: () => Japanese(principalId: principalId, japaneseName: 'N/A'),
    );
    return japanese.japaneseName;
  }
}
