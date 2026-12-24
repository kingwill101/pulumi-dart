// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_budget_auto_adjust_data_historical_option.dart';

class const GetBudgetAutoAdjustData({
  /// String that defines whether the budget auto-adjusts based on historical or forecasted data. Valid values: `FORECAST`, `HISTORICAL`.
  required final pulumi.Input<String> autoAdjustType,

  /// Historical data that the auto-adjusting budget is based on. See `historicalOptions` Block for details.
  required final pulumi.Input<List<GetBudgetAutoAdjustDataHistoricalOption>>
  historicalOptions,

  /// Last time that the budget was auto-adjusted.
  required final pulumi.Input<String> lastAutoAdjustTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoAdjustType': autoAdjustType,
      'historicalOptions':
          pulumi.Input.mapInputValue<
            List<GetBudgetAutoAdjustDataHistoricalOption>,
            List<Map<String, dynamic>>
          >(
            historicalOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetBudgetAutoAdjustDataHistoricalOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastAutoAdjustTime': lastAutoAdjustTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoAdjustType: pulumi.decodeInput(
        map['autoAdjustType'],
        pulumi.decodeString,
      ),
      historicalOptions: pulumi.decodeInput(
        map['historicalOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetAutoAdjustDataHistoricalOption.fromMap,
        ),
      ),
      lastAutoAdjustTime: pulumi.decodeInput(
        map['lastAutoAdjustTime'],
        pulumi.decodeString,
      ),
    );
  }
}
