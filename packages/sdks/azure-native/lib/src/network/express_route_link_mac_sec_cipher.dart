import 'package:pulumi/pulumi.dart' as pulumi;

/// Mac security cipher.
enum ExpressRouteLinkMacSecCipher(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGcmAes256("GcmAes256"),
  valueGcmAes128("GcmAes128"),
  valueGcmAesXpn128("GcmAesXpn128"),
  valueGcmAesXpn256("GcmAesXpn256");

  static ExpressRouteLinkMacSecCipher fromValue(String value) =>
      switch (value) {
        "GcmAes256" => .valueGcmAes256,
        "GcmAes128" => .valueGcmAes128,
        "GcmAesXpn128" => .valueGcmAesXpn128,
        "GcmAesXpn256" => .valueGcmAesXpn256,
        _ => throw ArgumentError(
          'Unknown ExpressRouteLinkMacSecCipher value: $value',
        ),
      };
}
