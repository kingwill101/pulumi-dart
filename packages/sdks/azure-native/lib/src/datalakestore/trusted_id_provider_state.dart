import 'package:pulumi/pulumi.dart' as pulumi;

/// The current state of the trusted identity provider feature for this Data Lake Store account.
enum TrustedIdProviderState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static TrustedIdProviderState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown TrustedIdProviderState value: $value'),
  };
}
