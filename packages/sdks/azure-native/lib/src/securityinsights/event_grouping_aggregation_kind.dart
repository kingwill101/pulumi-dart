import 'package:pulumi/pulumi.dart' as pulumi;

/// The event grouping aggregation kinds
enum EventGroupingAggregationKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSingleAlert("SingleAlert"),
  valueAlertPerResult("AlertPerResult");

  static EventGroupingAggregationKind fromValue(String value) =>
      switch (value) {
        "SingleAlert" => .valueSingleAlert,
        "AlertPerResult" => .valueAlertPerResult,
        _ => throw ArgumentError(
          'Unknown EventGroupingAggregationKind value: $value',
        ),
      };
}
