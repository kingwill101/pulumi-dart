import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify the details of in-transit encryption.
enum NetworkConfigInTransitEncryptionConfig(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  inTransitEncryptionConfigUnspecified(
    "IN_TRANSIT_ENCRYPTION_CONFIG_UNSPECIFIED",
  ),
  inTransitEncryptionDisabled("IN_TRANSIT_ENCRYPTION_DISABLED"),
  inTransitEncryptionInterNodeTransparent(
    "IN_TRANSIT_ENCRYPTION_INTER_NODE_TRANSPARENT",
  );

  static NetworkConfigInTransitEncryptionConfig fromValue(String value) =>
      switch (value) {
        "IN_TRANSIT_ENCRYPTION_CONFIG_UNSPECIFIED" =>
          .inTransitEncryptionConfigUnspecified,
        "IN_TRANSIT_ENCRYPTION_DISABLED" => .inTransitEncryptionDisabled,
        "IN_TRANSIT_ENCRYPTION_INTER_NODE_TRANSPARENT" =>
          .inTransitEncryptionInterNodeTransparent,
        _ => throw ArgumentError(
          'Unknown NetworkConfigInTransitEncryptionConfig value: $value',
        ),
      };
}
