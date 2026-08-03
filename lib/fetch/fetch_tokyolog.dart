import 'package:acorn_client/acorn_client.dart';
import 'package:flutter/material.dart';
import '../serverpod_client.dart';

class FetchTokyoLogRepository {
  List<Target> logList = [];
  late int detailId;

  Future<void> fetchAllTokyoLog() async {
    try {
      logList = await client.target.getTarget();
      debugPrint('Fetched Targets: ${logList.length} items');
    } catch (e) {
      debugPrint('Failed to fetch targets: $e');
    }
  }

  ///detailに保存してidを取得する
  Future<int> addTargetToDetail(String genre, String newTarget) async {
    try {
      var detailTarget = Detail(genre: genre, mot: newTarget);
      detailId = await client.detail.addDetail(detailTarget);
      return detailId;
    } catch (e) {
      debugPrint('Failed to add detail: $e');
      return 0;
    }
  }

  ///detailIdを使って、targetに保存する
  Future<void> addTargetAndFetch(String newTarget, int detailId) async {
    try {
      var target = Target(specialite: newTarget, detailId: detailId);
      logList = await client.target.addAndReturnTarget(target);
    } catch (e) {
      debugPrint('Failed to add target: $e');
    }
  }
}
