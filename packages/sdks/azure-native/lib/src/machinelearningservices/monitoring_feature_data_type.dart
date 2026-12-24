import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the data type of the metric threshold.
enum MonitoringFeatureDataType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  numerical("Numerical"),
  categorical("Categorical");

  static MonitoringFeatureDataType fromValue(String value) => switch (value) {
    "Numerical" => .numerical,
    "Categorical" => .categorical,
    _ => throw ArgumentError('Unknown MonitoringFeatureDataType value: $value'),
  };
}
