import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum AnomalyResultEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  anomalous("anomalous"),
  normal("normal");

  static AnomalyResultEnum fromValue(String value) => switch (value) {
    "anomalous" => .anomalous,
    "normal" => .normal,
    _ => throw ArgumentError('Unknown AnomalyResultEnum value: $value'),
  };
}
