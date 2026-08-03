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

class TabletBody extends StatelessWidget {
  const TabletBody({super.key});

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
                buttonText: 'INDEX',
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
                int result = await model.save();
                String title;
                String content;

                switch (result) {
                  case 0:
                    title = 'Succeeded';
                    content = 'Thank you for adding Information';
                    break;
                  case 1:
                    title = 'Failed';
                    content = 'Oops! Something went wrong...';
                    break;
                  case 2:
                    title = 'Failed';
                    content = 'Required fields are missing';
                    break;
                  case 3:
                    title = '区市町村名が未選択です';
                    content = '区市町村名を選択してください';
                    break;
                  default:
                    title = 'Unexpected Error';
                    content = 'Please try again later';
                    break;
                }

                if (!context.mounted) return;

                if (result == 3) {
                  model.showMunicipalityRequiredDialog(context);
                  return;
                }

                model.showCustomDialog(context, title, content);
              },
              label: const Text('SAVE'),
            ),
            body: Container(
              constraints: const BoxConstraints.expand(),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/background.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            flex: 1,
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(100, 20, 100, 20),
                              child: Text(
                                'WHAT',
                                style: TextStyle(
                                  fontSize: 24,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    20,
                                    20,
                                    20,
                                    8,
                                  ),
                                  child: TffFormat(
                                    hintText: '',
                                    onChanged: (text) {
                                      model.setNewName(text);
                                    },
                                    tffColor1: const Color(0xFF2f4f4f),
                                    tffColor2: const Color(0x99e6e6fa),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          const Expanded(
                            flex: 1,
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(100, 20, 100, 20),
                              child: Text(
                                'WHEN',
                                style: TextStyle(
                                  fontSize: 24,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Padding(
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
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: NumFormat(
                                      hintText: 'year',
                                      onChanged: (value) {
                                        model.setNewYearD(value);
                                      },
                                      tffColor1: Colors.black54,
                                      tffColor2: const Color(0x99e6e6fa),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: NumFormat(
                                      hintText: 'Month 1-12 or 0',
                                      onChanged: (value) {
                                        model.setNewMonth(value);
                                      },
                                      tffColor1: Colors.black54,
                                      tffColor2: const Color(0x99e6e6fa),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      8,
                                      8,
                                      20,
                                      8,
                                    ),
                                    child: NumFormat(
                                      hintText: 'Date 1-31 or 0',
                                      onChanged: (value) {
                                        model.setNewDay(value);
                                      },
                                      tffColor1: Colors.black54,
                                      tffColor2: const Color(0x99e6e6fa),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Expanded(
                            flex: 1,
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(100, 20, 100, 20),
                              child: Text(
                                'WHERE',
                                style: TextStyle(
                                  fontSize: 24,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Column(
                              children: [
                                const HintText(hintText: '現在の地名'),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: ShadowedContainer(
                                          child: ButtonFormat(
                                            label: '選択肢を表示',
                                            onPressed:
                                                model.showMunicipalityOptions,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: BlankTextFormat(
                                        text: model.precise,
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Wrap(
                                    spacing: 5.0,
                                    children: model.currentDisplayList.map((
                                      item,
                                    ) {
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

                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    20,
                                    50,
                                    20,
                                    20,
                                  ),
                                  child: ShadowedContainer(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: const Text(''),
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              20,
                                              8,
                                              20,
                                              8,
                                            ),
                                            child: ShadowedContainer(
                                              child: RadioButtonRowFormat(
                                                options: model.ns,
                                                onChanged: (String? value) {
                                                  model.selectedLatitudeHemisphere =
                                                      value!;
                                                },
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: NumFormat(
                                              hintText: 'latitude',
                                              onChanged: (value) {
                                                model.nsSwitch(value);
                                              },
                                              tffColor1: Colors.black54,
                                              tffColor2: const Color(
                                                0x99e6e6fa,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              20,
                                              8,
                                              20,
                                              8,
                                            ),
                                            child: ShadowedContainer(
                                              child: RadioButtonRowFormat(
                                                options: model.ew,
                                                onChanged: (String? value) {
                                                  model.selectedLongitudeHemisphere =
                                                      value!;
                                                },
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: NumFormat(
                                              hintText: 'longitude',
                                              onChanged: (value) {
                                                model.ewSwitch(value);
                                              },
                                              tffColor1: Colors.black54,
                                              tffColor2: const Color(
                                                0x99e6e6fa,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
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
