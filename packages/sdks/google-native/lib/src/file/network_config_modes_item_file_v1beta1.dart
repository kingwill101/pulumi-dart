import 'package:pulumi/pulumi.dart' as pulumi;

enum NetworkConfigModesItemFileV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  addressModeUnspecified("ADDRESS_MODE_UNSPECIFIED"),
  modeIpv4("MODE_IPV4");

  static NetworkConfigModesItemFileV1beta1 fromValue(String value) =>
      switch (value) {
        "ADDRESS_MODE_UNSPECIFIED" => .addressModeUnspecified,
        "MODE_IPV4" => .modeIpv4,
        _ => throw ArgumentError(
          'Unknown NetworkConfigModesItemFileV1beta1 value: $value',
        ),
      };
}
