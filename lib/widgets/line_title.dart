import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class LineTitle {
  static getTitleData() => FlTitlesData(
        show: true,
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (value, meta) {
              const style = TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              );
              Widget text;
              switch (value.toInt()) {
                case 0:
                  text = Text('Sep', style: style);
                  break;
                case 2:
                  text = Text('Nov', style: style);
                  break;
                case 4:
                  text = Text('Mar', style: style);
                  break;
                case 6:
                  text = Text('Jul', style: style);
                  break;
                default:
                  text = Text('', style: style);
                  break;
              }
              return SideTitleWidget(
                axisSide: meta.axisSide,
                child: text,
              );
            },
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (value, meta) {
              const style = TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              );
              return Text(value.toInt().toString(), style: style);
            },
            reservedSize: 28,
          ),
        ),
      );
}
