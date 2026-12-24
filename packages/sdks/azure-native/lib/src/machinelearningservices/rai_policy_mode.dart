import 'package:pulumi/pulumi.dart' as pulumi;

/// Content Filters mode.
enum RaiPolicyMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueDeferred("Deferred"),
  valueBlocking("Blocking");

  static RaiPolicyMode fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "Deferred" => .valueDeferred,
    "Blocking" => .valueBlocking,
    _ => throw ArgumentError('Unknown RaiPolicyMode value: $value'),
  };
}
