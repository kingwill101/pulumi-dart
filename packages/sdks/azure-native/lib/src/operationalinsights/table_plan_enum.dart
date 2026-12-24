import 'package:pulumi/pulumi.dart' as pulumi;

/// Instruct the system how to handle and charge the logs ingested to this table.
enum TablePlanEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  analytics("Analytics"),
  auxiliary("Auxiliary");

  static TablePlanEnum fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Analytics" => .analytics,
    "Auxiliary" => .auxiliary,
    _ => throw ArgumentError('Unknown TablePlanEnum value: $value'),
  };
}
