import 'package:pulumi/pulumi.dart' as pulumi;

enum InterconnectRequestedFeaturesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ifMacsec("IF_MACSEC");

  static InterconnectRequestedFeaturesItem fromValue(String value) =>
      switch (value) {
        "IF_MACSEC" => .ifMacsec,
        _ => throw ArgumentError(
          'Unknown InterconnectRequestedFeaturesItem value: $value',
        ),
      };
}
