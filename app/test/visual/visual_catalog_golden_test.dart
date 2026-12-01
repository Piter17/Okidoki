import 'package:alchemist/alchemist.dart';
import 'package:flutter/material.dart';
import 'package:okidoki/visual_catalog/visual_catalog.dart';

void main() {
  for (final scenario in visualScenarios) {
    for (final brightness in Brightness.values) {
      goldenTest(
        '${scenario.name} - ${brightness.name}',
        fileName: '${scenario.id}_${brightness.name}',
        constraints: BoxConstraints.tight(scenario.size),
        pumpBeforeTest: pumpNTimes(2, const Duration(milliseconds: 100)),
        builder: () => VisualScenarioWidget(
          scenario: scenario,
          brightness: brightness,
        ),
      );
    }
  }
}
