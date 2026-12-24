import 'package:pulumi/pulumi.dart' as pulumi;

/// Notification options.
enum NotificationOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  none("None"),
  emitSpendingLimit("EmitSpendingLimit");

  static NotificationOptions fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "None" => .none,
    "EmitSpendingLimit" => .emitSpendingLimit,
    _ => throw ArgumentError('Unknown NotificationOptions value: $value'),
  };
}
