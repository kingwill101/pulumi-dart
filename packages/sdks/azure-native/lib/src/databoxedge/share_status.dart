import 'package:pulumi/pulumi.dart' as pulumi;

/// Current status of the share.
enum ShareStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOffline("Offline"),
  valueUnknown("Unknown"),
  valueOK("OK"),
  valueUpdating("Updating"),
  valueNeedsAttention("NeedsAttention");

  static ShareStatus fromValue(String value) => switch (value) {
    "Offline" => .valueOffline,
    "Unknown" => .valueUnknown,
    "OK" => .valueOK,
    "Updating" => .valueUpdating,
    "NeedsAttention" => .valueNeedsAttention,
    _ => throw ArgumentError('Unknown ShareStatus value: $value'),
  };
}
