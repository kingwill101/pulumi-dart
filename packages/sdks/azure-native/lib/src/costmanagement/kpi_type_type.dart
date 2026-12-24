import 'package:pulumi/pulumi.dart' as pulumi;

/// KPI type (Forecast, Budget).
enum KpiTypeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueForecast("Forecast"),
  valueBudget("Budget");

  static KpiTypeType fromValue(String value) => switch (value) {
    "Forecast" => .valueForecast,
    "Budget" => .valueBudget,
    _ => throw ArgumentError('Unknown KpiTypeType value: $value'),
  };
}
