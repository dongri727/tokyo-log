import 'package:flutter/material.dart';
import 'dart:math';
import 'package:acorn_client/acorn_client.dart';
import '../lists/epoch_list.dart';
import '../lists/location_list.dart';
import '../serverpod_client.dart';
import 'principal_page.dart';

class PrincipalModel extends ChangeNotifier {
  double log10(num x) => log(x) / ln10;

  var newYearD = 0.0; //変換用の年
  var newYearI = 0; //入力された年
  var newAnnee = ''; //時代を含む年
  var newMonth = 0; //入力された月
  var newDay = 0; //入力された日
  late int newPoint; //時間軸point
  late double newLogarithm; //2100年基点対数
  var newName = ''; //事象名
  var calendarNo = 0; //時代コード
  var newLatitude = 0.0;
  var newLongitude = 0.0;
  bool hasLatitudeInput = false;
  bool hasLongitudeInput = false;

  List<String> periodsJa = epochJa;

  List<String> ns = ['N', 'S'];
  String selectedLatitudeHemisphere = 'N';

  void nsSwitch(String value) {
    final parsedValue = double.tryParse(value);
    if (parsedValue == null) {
      hasLatitudeInput = false;
      return;
    }

    hasLatitudeInput = true;
    switch (selectedLatitudeHemisphere) {
      case 'N':
        newLatitude = parsedValue;
        break;
      case 'S':
        newLatitude = -parsedValue;
        break;
    }
  }

  List<String> ew = ['E', 'W'];
  String selectedLongitudeHemisphere = 'E';

  void ewSwitch(String value) {
    final parsedValue = double.tryParse(value);
    if (parsedValue == null) {
      hasLongitudeInput = false;
      return;
    }

    hasLongitudeInput = true;
    switch (selectedLongitudeHemisphere) {
      case 'E':
        newLongitude = parsedValue;
        break;
      case 'W':
        newLongitude = -parsedValue;
        break;
    }
  }

  List<String> currentDisplayList = [];

  String location = 'Japan';
  String precise = "";

  final List<String> filtersPlaces = <String>[];
  String chosenPlace = '';

  void updatePrecise(String newPrecise) {
    precise = newPrecise;
    notifyListeners();
  }

  void showMunicipalityOptions() {
    currentDisplayList = tokyoMunicipalities
        .map((municipality) => municipality.name)
        .toList();
    notifyListeners();
  }

  //WHATを記入
  setNewName(text) {
    newName = text;
    notifyListeners();
  }

  //WHENを記入
  String selectedCalendar = 'Common-Era';

  void setCalendar(String? value) {
    if (value != null) {
      //selectedCalendar = value;
      switch (value) {
        case '〜十億年前':
          selectedCalendar = 'Billion Years';
          break;
        case '〜百万年前':
          selectedCalendar = 'Million Years';
          break;
        case '千年単位':
          selectedCalendar = 'Thousand Years';
          break;
        case '炭素年代測定':
          selectedCalendar = 'Years by Dating Methods';
          break;
        case '紀元前':
          selectedCalendar = 'Before-CommonEra';
          break;
        case '西暦':
          selectedCalendar = 'Common-Era';
          break;
      }
    }
    notifyListeners();
  }

  setNewYearD(value) {
    newYearD = double.parse(value);
    notifyListeners();
  }

  setNewMonth(value) {
    try {
      newMonth = int.parse(value);
    } catch (e) {
      newMonth = 0;
    }
    notifyListeners();
  }

  setNewDay(value) {
    try {
      newDay = int.parse(value);
    } catch (e) {
      newDay = 0;
    }
    notifyListeners();
  }

  /// convert the years depending on the selected calendar period
  void convertPoint() {
    switch (selectedCalendar) {
      case 'Billion Years':
        newYearI = (newYearD * 1000000000).round();
        newYearI = -newYearI.abs();
        break;
      case 'Million Years':
        newYearI = (newYearD * 1000000).round();
        newYearI = -newYearI.abs();
        break;
      case 'Thousand Years':
        newYearI = (newYearD * 1000).round();
        newYearI = -newYearI.abs();
        break;
      case 'Years by Dating Methods':
        newYearI = (2000 - newYearD).round();
        break;
      case 'Before-CommonEra':
        newYearI = (newYearD).round();
        newYearI = -newYearI.abs();
        break;
      case 'Common-Era':
        newYearI = (newYearD).round();
        break;
    }

    ///make data of point
    newPoint =
        (((newYearI - 1) * 366 + (newMonth - 1) * 30.5 + newDay).toDouble())
            .round();

    ///make data of logarithm
    newLogarithm = double.parse(
      (5885.0 - (1000 * (log10((newPoint - 768600).abs())))).toStringAsFixed(4),
    );

    switch (selectedCalendar) {
      case 'Billion Years':
        newAnnee = '${newYearD}B years ago';
        break;
      case 'Million Years':
        newAnnee = '${newYearD}M years ago';
        break;
      case 'Thousand Years':
        newAnnee = '${newYearD}K years ago';
        break;
      case 'Years by Dating Methods':
        newAnnee = 'about $newYearD years ago';
        break;
      case 'Before-CommonEra':
        newAnnee = 'BCE ${(newYearD).round()}';
        break;
      case 'Common-Era':
        newAnnee = 'CE ${(newYearD).round()}';
        break;
    }
  }

  Future<int> save() async {
    final municipality = findTokyoMunicipality(precise);
    if (municipality == null) {
      return 3;
    }

    if (newYearI != 0 && newName != "") {
      try {
        final latitude = hasLatitudeInput ? newLatitude : municipality.latitude;
        final longitude = hasLongitudeInput
            ? newLongitude
            : municipality.longitude;

        var principal = Principal(
          period: selectedCalendar,
          annee: newAnnee,
          month: newMonth,
          day: newDay,
          point: newPoint,
          affair: newName,
          location: 'Japan',
          precise: municipality.name,
        );

        var withMap = WithMap(
          principalId: 0,
          annee: newAnnee,
          affair: newName,
          location: 'Japan',
          precise: municipality.name,
          latitude: latitude,
          longitude: longitude,
          logarithm: newLogarithm,
          updatedAt: DateTime.now().toUtc(),
          deletedAt: null,
        );

        final principalId = await client.tokyoLog.createTokyoLogEntry(
          principal: principal,
          japaneseName: newName,
          withMap: withMap,
        );
        debugPrint('Saved TokyoLog principalId: $principalId');

        return 0;
      } catch (e, st) {
        debugPrint('save() failed: $e');
        debugPrint('catch st: $st');
        return 1;
      }
    } else {
      return 2;
    }
  }

  void showCustomDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: <Widget>[
            GestureDetector(
              child: const Text('OK'),
              onTap: () {
                Navigator.push<String>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PrincipalPage(),
                  ),
                ); // ダイアログを閉じる
              },
            ),
          ],
        );
      },
    );
  }

  void showMunicipalityRequiredDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('区市町村名が未選択です'),
          content: const Text('区市町村名を選択してください'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
