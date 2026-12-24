import 'package:pulumi/pulumi.dart' as pulumi;

/// The linked operation.
enum LinkedOperation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  crossResourceGroupResourceMove("CrossResourceGroupResourceMove"),
  crossSubscriptionResourceMove("CrossSubscriptionResourceMove");

  static LinkedOperation fromValue(String value) => switch (value) {
    "None" => .none,
    "CrossResourceGroupResourceMove" => .crossResourceGroupResourceMove,
    "CrossSubscriptionResourceMove" => .crossSubscriptionResourceMove,
    _ => throw ArgumentError('Unknown LinkedOperation value: $value'),
  };
}
