import 'package:pulumi/pulumi.dart' as pulumi;

/// The valid value is Lifecycle
enum RuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLifecycle("Lifecycle");

  static RuleType fromValue(String value) => switch (value) {
    "Lifecycle" => .valueLifecycle,
    _ => throw ArgumentError('Unknown RuleType value: $value'),
  };
}
