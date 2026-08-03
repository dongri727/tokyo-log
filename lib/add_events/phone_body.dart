import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../hints/add_hint_page.dart';
import '../index.dart';
import '../utils/blank_text_format.dart';
import '../utils/button_format.dart';
import '../utils/chips_format.dart';
import '../utils/dropdown_button_format.dart';
import '../utils/navi_button.dart';
import '../utils/shadowed_container.dart';
import '../utils/tff_format.dart';
import 'principal_model.dart';

class PhoneBody extends StatelessWidget {
  const PhoneBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<PrincipalModel>(
      create: (_) => PrincipalModel(),
      child: Consumer<PrincipalModel>(
        builder: (_, model, child) {
          final List<String> optionsP = model.periodsJa;

          return Scaffold(
            appBar: AppBar(
              leading: const NavigationButton(
                destinationPage: IndexPage(),
                buttonText: '一覧',
              ),
              leadingWidth: 100,
              title: const Text('できごとを登録'),
              actions: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddHintPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.question_mark, color: Colors.blue),
                ),
              ],
            ),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () async {
                model.convertPoint();
                final int result = await model.save();

                late final String title;
                late final String content;

                switch (result) {
                  case 0:
                    title = '登録しました';
                    content = '情報の追加ありがとうございます';
                    break;
                  case 1:
                    title = '登録できませんでした';
                    content = 'エラーが発生しました';
                    break;
                  case 2:
                    title = '入力不足です';
                    content = '必須項目を入力してください';
                    break;
                  case 3:
                    title = '区市町村名が未選択です';
                    content = '区市町村名を選択してください';
                    break;
                  default:
                    title = '予期しないエラー';
                    content = 'しばらくしてから、もう一度お試しください';
                    break;
                }

                if (!context.mounted) return;

                if (result == 3) {
                  model.showMunicipalityRequiredDialog(context);
                  return;
                }

                model.showCustomDialog(context, title, content);
              },
              label: const Text('保存'),
            ),
            body: Container(
              constraints: const BoxConstraints.expand(),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/background.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Scrollbar(
                thumbVisibility: true,
                thickness: 10.0,
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const Padding(
                          padding: EdgeInsets.fromLTRB(100, 50, 100, 20),
                          child: Text(
                            'WHAT',
                            style: TextStyle(fontSize: 24, color: Colors.white),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                          child: TffFormat(
                            hintText: 'できごとの名称',
                            onChanged: (text) {
                              model.setNewName(text);
                            },
                            tffColor1: const Color(0xFF2f4f4f),
                            tffColor2: const Color(0x99e6e6fa),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.fromLTRB(100, 20, 100, 20),
                          child: Text(
                            'WHEN',
                            style: TextStyle(fontSize: 24, color: Colors.white),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: ShadowedContainer(
                            child: CustomDropdownButton(
                              selectedValue: model.selectedCalendar,
                              options: optionsP,
                              onChanged: (value) {
                                model.setCalendar(value);
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(30, 8, 30, 8),
                          child: NumFormat(
                            hintText: '年',
                            onChanged: (value) {
                              model.setNewYearD(value);
                            },
                            tffColor1: Colors.black54,
                            tffColor2: const Color(0x99e6e6fa),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(30, 8, 30, 8),
                          child: NumFormat(
                            hintText: '月（1〜12、不明は0）',
                            onChanged: (value) {
                              model.setNewMonth(value);
                            },
                            tffColor1: Colors.black54,
                            tffColor2: const Color(0x99e6e6fa),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(30, 8, 30, 8),
                          child: NumFormat(
                            hintText: '日（1〜31、不明は0）',
                            onChanged: (value) {
                              model.setNewDay(value);
                            },
                            tffColor1: Colors.black54,
                            tffColor2: const Color(0x99e6e6fa),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.fromLTRB(100, 20, 100, 20),
                          child: Text(
                            'WHERE',
                            style: TextStyle(fontSize: 24, color: Colors.white),
                          ),
                        ),
                        const HintText(hintText: '現在の区市町村名'),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ShadowedContainer(
                            child: ButtonFormat(
                              label: '選択肢を表示',
                              onPressed: model.showMunicipalityOptions,
                            ),
                          ),
                        ),
                        BlankTextFormat(text: model.precise),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Wrap(
                            spacing: 5.0,
                            children: model.currentDisplayList.map((item) {
                              return ChoiceSIFormat(
                                choiceSIList: model.filtersPlaces,
                                choiceSIKey: item,
                                onChoiceSISelected: (choiceSIKey) {
                                  final isSelected = model.filtersPlaces
                                      .contains(choiceSIKey);
                                  model.chosenPlace = isSelected
                                      ? choiceSIKey
                                      : '';
                                  model.updatePrecise(
                                    isSelected ? choiceSIKey : '',
                                  );
                                },
                              );
                            }).toList(),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.fromLTRB(20, 50, 20, 20),
                          child: ShadowedContainer(
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(20, 8, 20, 8),
                              child: Text('緯度・経度がわかる場合は入力してください'),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ShadowedContainer(
                            child: RadioButtonRowFormat(
                              options: model.ns,
                              onChanged: (String? value) {
                                if (value != null) {
                                  model.selectedLatitudeHemisphere = value;
                                }
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: NumFormat(
                            hintText: '緯度',
                            onChanged: (value) {
                              model.nsSwitch(value);
                            },
                            tffColor1: Colors.black54,
                            tffColor2: const Color(0x99e6e6fa),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ShadowedContainer(
                            child: RadioButtonRowFormat(
                              options: model.ew,
                              onChanged: (String? value) {
                                if (value != null) {
                                  model.selectedLongitudeHemisphere = value;
                                }
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: NumFormat(
                            hintText: '経度',
                            onChanged: (value) {
                              model.ewSwitch(value);
                            },
                            tffColor1: Colors.black54,
                            tffColor2: const Color(0x99e6e6fa),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
