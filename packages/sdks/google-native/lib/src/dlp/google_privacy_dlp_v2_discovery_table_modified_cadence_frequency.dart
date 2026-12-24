import 'package:pulumi/pulumi.dart' as pulumi;

/// How frequently data profiles can be updated when tables are modified. Defaults to never.
enum GooglePrivacyDlpV2DiscoveryTableModifiedCadenceFrequency(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  updateFrequencyUnspecified("UPDATE_FREQUENCY_UNSPECIFIED"),
  updateFrequencyNever("UPDATE_FREQUENCY_NEVER"),
  updateFrequencyDaily("UPDATE_FREQUENCY_DAILY"),
  updateFrequencyMonthly("UPDATE_FREQUENCY_MONTHLY");

  static GooglePrivacyDlpV2DiscoveryTableModifiedCadenceFrequency fromValue(
    String value,
  ) => switch (value) {
    "UPDATE_FREQUENCY_UNSPECIFIED" => .updateFrequencyUnspecified,
    "UPDATE_FREQUENCY_NEVER" => .updateFrequencyNever,
    "UPDATE_FREQUENCY_DAILY" => .updateFrequencyDaily,
    "UPDATE_FREQUENCY_MONTHLY" => .updateFrequencyMonthly,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2DiscoveryTableModifiedCadenceFrequency value: $value',
    ),
  };
}
