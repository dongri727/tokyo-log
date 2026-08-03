import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_echarts/flutter_echarts.dart';

import '../utils/gl_script.dart';

class Pacific extends StatelessWidget {
  final List<Map<String, dynamic>> scatterData;

  const Pacific({super.key, required this.scatterData});

  @override
  Widget build(BuildContext context) {
    if (scatterData.isEmpty) {
      return const Center(child: Text('表示範囲内のTokyoLogデータがありません'));
    }

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: SizedBox(
            width: 1200,
            height: 1000,
            child: Echarts(
              extensions: const [glScript],
              option:
                  '''
(function() {
  return {
    tooltip: {
      show: true,
      trigger: 'item',
      formatter: function(params) {
        var data = params.data;
        return data.name
          + '<br>東経: ' + data.longitude.toFixed(4)
          + '°<br>北緯: ' + data.latitude.toFixed(4)
          + '°<br>logarithm: ' + data.logarithm.toFixed(4);
      }
    },
    grid3D: {
      boxWidth: 120,
      boxHeight: 120,
      boxDepth: 120,
      viewControl: {
        alpha: 28,
        beta: -38,
        projection: 'orthographic'
      },
      light: {
        main: {intensity: 1.2},
        ambient: {intensity: 0.4}
      }
    },
    xAxis3D: {
      type: 'value',
      min: -10,
      max: 10,
      interval: 5,
      name: '東経',
      axisLabel: {
        formatter: function(value) {
          return (value + 145) + '°';
        }
      },
      axisLine: {lineStyle: {color: '#7fbfff'}}
    },
    yAxis3D: {
      type: 'value',
      min: -10,
      max: 10,
      interval: 5,
      name: '北緯',
      axisLabel: {
        formatter: function(value) {
          return (value + 27) + '°';
        }
      },
      axisLine: {lineStyle: {color: '#7fbfff'}}
    },
    zAxis3D: {
      type: 'value',
      min: -10,
      max: 10,
      interval: 5,
      name: 'timeline',
      axisLabel: {
        formatter: function(value) {
          return value * 40 + 1050;
        }
      },
      axisLine: {lineStyle: {color: '#7fbfff'}}
    },
    series: [
      {
        type: 'scatter3D',
        symbolSize: 7,
        data: ${json.encode(scatterData)},
        label: {
          show: true,
          textStyle: {
            fontSize: 12,
            borderWidth: 1
          },
          formatter: function(param) {
            return param.data.name;
          }
        },
        itemStyle: {
          color: 'yellow',
          opacity: 0.85
        }
      }
    ]
  };
})()
''',
            ),
          ),
        ),
      ),
    );
  }
}
