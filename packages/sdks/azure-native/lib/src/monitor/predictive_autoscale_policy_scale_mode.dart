import 'package:pulumi/pulumi.dart' as pulumi;

/// the predictive autoscale mode
enum PredictiveAutoscalePolicyScaleMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueForecastOnly("ForecastOnly"),
  valueEnabled("Enabled");

  static PredictiveAutoscalePolicyScaleMode fromValue(String value) =>
      switch (value) {
        "Disabled" => .valueDisabled,
        "ForecastOnly" => .valueForecastOnly,
        "Enabled" => .valueEnabled,
        _ => throw ArgumentError(
          'Unknown PredictiveAutoscalePolicyScaleMode value: $value',
        ),
      };
}
