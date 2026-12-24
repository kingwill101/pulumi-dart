import 'package:pulumi/pulumi.dart' as pulumi;

/// The quota policy.
enum QuotaPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  none("None"),
  restricted("Restricted");

  static QuotaPolicy fromValue(String value) => switch (value) {
    "Default" => .default_,
    "None" => .none,
    "Restricted" => .restricted,
    _ => throw ArgumentError('Unknown QuotaPolicy value: $value'),
  };
}
