import 'package:pulumi/pulumi.dart' as pulumi;

/// Defaults to Mode.AUTO.
enum GoogleCloudRetailV2alphaSearchRequestPersonalizationSpecMode(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  auto("AUTO"),
  disabled("DISABLED");

  static GoogleCloudRetailV2alphaSearchRequestPersonalizationSpecMode fromValue(
    String value,
  ) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "AUTO" => .auto,
    "DISABLED" => .disabled,
    _ => throw ArgumentError(
      'Unknown GoogleCloudRetailV2alphaSearchRequestPersonalizationSpecMode value: $value',
    ),
  };
}
