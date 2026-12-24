// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_auto_adjust_data_historical_options.dart';

class const BudgetAutoAdjustData({
  /// Whether your budget auto-adjusts based on historical or forecasted data. Valid values: `FORECAST`, `HISTORICAL`.
  required final pulumi.Input<String> autoAdjustType,

  /// Configuration block of Historical Options. Required for `autoAdjustType` of `HISTORICAL`. Defines the historical data that your auto-adjusting budget is based on.
  final pulumi.Input<BudgetAutoAdjustDataHistoricalOptions?>? historicalOptions,

  /// Last time that your budget was auto-adjusted.
  final pulumi.Input<String?>? lastAutoAdjustTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoAdjustType': autoAdjustType,
      'historicalOptions':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetAutoAdjustDataHistoricalOptions,
            Map<String, dynamic>
          >(historicalOptions, (value) => value.toMap()),
      'lastAutoAdjustTime': ?lastAutoAdjustTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoAdjustType: pulumi.decodeInput(
        map['autoAdjustType'],
        pulumi.decodeString,
      ),
      historicalOptions: pulumi.decodeOptionalObjectInput(
        map['historicalOptions'],
        BudgetAutoAdjustDataHistoricalOptions.fromMap,
      ),
      lastAutoAdjustTime: pulumi.decodeOptionalInput(
        map['lastAutoAdjustTime'],
        pulumi.decodeString,
      ),
    );
  }
}
