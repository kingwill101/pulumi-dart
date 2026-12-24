import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the ReconciliationPolicy
enum ReconciliationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  inactive("inactive"),
  active("active");

  static ReconciliationState fromValue(String value) => switch (value) {
    "inactive" => .inactive,
    "active" => .active,
    _ => throw ArgumentError('Unknown ReconciliationState value: $value'),
  };
}
