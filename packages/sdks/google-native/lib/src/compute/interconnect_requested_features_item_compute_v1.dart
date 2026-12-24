import 'package:pulumi/pulumi.dart' as pulumi;

enum InterconnectRequestedFeaturesItemComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  ifMacsec("IF_MACSEC");

  static InterconnectRequestedFeaturesItemComputeV1 fromValue(String value) =>
      switch (value) {
        "IF_MACSEC" => .ifMacsec,
        _ => throw ArgumentError(
          'Unknown InterconnectRequestedFeaturesItemComputeV1 value: $value',
        ),
      };
}
