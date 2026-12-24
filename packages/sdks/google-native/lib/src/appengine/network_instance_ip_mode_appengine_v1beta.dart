import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP mode for instances. Only applicable in the App Engine flexible environment.
enum NetworkInstanceIpModeAppengineV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  instanceIpModeUnspecified("INSTANCE_IP_MODE_UNSPECIFIED"),
  external("EXTERNAL"),
  internal("INTERNAL");

  static NetworkInstanceIpModeAppengineV1beta fromValue(String value) =>
      switch (value) {
        "INSTANCE_IP_MODE_UNSPECIFIED" => .instanceIpModeUnspecified,
        "EXTERNAL" => .external,
        "INTERNAL" => .internal,
        _ => throw ArgumentError(
          'Unknown NetworkInstanceIpModeAppengineV1beta value: $value',
        ),
      };
}
