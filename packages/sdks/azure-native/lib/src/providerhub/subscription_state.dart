import 'package:pulumi/pulumi.dart' as pulumi;

/// The subscription state.
enum SubscriptionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notDefined("NotDefined"),
  enabled("Enabled"),
  warned("Warned"),
  pastDue("PastDue"),
  disabled("Disabled"),
  deleted("Deleted");

  static SubscriptionState fromValue(String value) => switch (value) {
    "NotDefined" => .notDefined,
    "Enabled" => .enabled,
    "Warned" => .warned,
    "PastDue" => .pastDue,
    "Disabled" => .disabled,
    "Deleted" => .deleted,
    _ => throw ArgumentError('Unknown SubscriptionState value: $value'),
  };
}
