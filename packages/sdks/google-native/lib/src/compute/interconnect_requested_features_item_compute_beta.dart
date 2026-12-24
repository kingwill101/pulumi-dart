import 'package:pulumi/pulumi.dart' as pulumi;

enum InterconnectRequestedFeaturesItemComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  ifMacsec("IF_MACSEC");

  static InterconnectRequestedFeaturesItemComputeBeta fromValue(String value) =>
      switch (value) {
        "IF_MACSEC" => .ifMacsec,
        _ => throw ArgumentError(
          'Unknown InterconnectRequestedFeaturesItemComputeBeta value: $value',
        ),
      };
}
