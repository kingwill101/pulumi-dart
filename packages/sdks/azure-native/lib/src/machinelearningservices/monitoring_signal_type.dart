import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the type of signal to monitor.
enum MonitoringSignalType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dataDrift("DataDrift"),
  predictionDrift("PredictionDrift"),
  dataQuality("DataQuality"),
  featureAttributionDrift("FeatureAttributionDrift"),
  custom("Custom");

  static MonitoringSignalType fromValue(String value) => switch (value) {
    "DataDrift" => .dataDrift,
    "PredictionDrift" => .predictionDrift,
    "DataQuality" => .dataQuality,
    "FeatureAttributionDrift" => .featureAttributionDrift,
    "Custom" => .custom,
    _ => throw ArgumentError('Unknown MonitoringSignalType value: $value'),
  };
}
