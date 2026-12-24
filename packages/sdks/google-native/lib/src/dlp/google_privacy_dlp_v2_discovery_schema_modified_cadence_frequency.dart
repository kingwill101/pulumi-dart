import 'package:pulumi/pulumi.dart' as pulumi;

/// How frequently profiles may be updated when schemas are modified. Defaults to monthly.
enum GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceFrequency(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  updateFrequencyUnspecified("UPDATE_FREQUENCY_UNSPECIFIED"),
  updateFrequencyNever("UPDATE_FREQUENCY_NEVER"),
  updateFrequencyDaily("UPDATE_FREQUENCY_DAILY"),
  updateFrequencyMonthly("UPDATE_FREQUENCY_MONTHLY");

  static GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceFrequency fromValue(
    String value,
  ) => switch (value) {
    "UPDATE_FREQUENCY_UNSPECIFIED" => .updateFrequencyUnspecified,
    "UPDATE_FREQUENCY_NEVER" => .updateFrequencyNever,
    "UPDATE_FREQUENCY_DAILY" => .updateFrequencyDaily,
    "UPDATE_FREQUENCY_MONTHLY" => .updateFrequencyMonthly,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceFrequency value: $value',
    ),
  };
}
