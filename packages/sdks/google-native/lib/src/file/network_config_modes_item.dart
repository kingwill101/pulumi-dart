import 'package:pulumi/pulumi.dart' as pulumi;

enum NetworkConfigModesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  addressModeUnspecified("ADDRESS_MODE_UNSPECIFIED"),
  modeIpv4("MODE_IPV4");

  static NetworkConfigModesItem fromValue(String value) => switch (value) {
    "ADDRESS_MODE_UNSPECIFIED" => .addressModeUnspecified,
    "MODE_IPV4" => .modeIpv4,
    _ => throw ArgumentError('Unknown NetworkConfigModesItem value: $value'),
  };
}
