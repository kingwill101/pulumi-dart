import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Confidential Ledger
enum LedgerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valuePublic("Public"),
  valuePrivate("Private");

  static LedgerType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Public" => .valuePublic,
    "Private" => .valuePrivate,
    _ => throw ArgumentError('Unknown LedgerType value: $value'),
  };
}
