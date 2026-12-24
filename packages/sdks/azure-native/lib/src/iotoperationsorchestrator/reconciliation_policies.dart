import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy type
enum ReconciliationPolicies(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  periodic("periodic");

  static ReconciliationPolicies fromValue(String value) => switch (value) {
    "periodic" => .periodic,
    _ => throw ArgumentError('Unknown ReconciliationPolicies value: $value'),
  };
}
