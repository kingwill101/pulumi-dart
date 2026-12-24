import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies if the IP is exposed to the public internet or private VNET.
enum ContainerGroupIpAddressType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePublic("Public"),
  valuePrivate("Private");

  static ContainerGroupIpAddressType fromValue(String value) => switch (value) {
    "Public" => .valuePublic,
    "Private" => .valuePrivate,
    _ => throw ArgumentError(
      'Unknown ContainerGroupIpAddressType value: $value',
    ),
  };
}
