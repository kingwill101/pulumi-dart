import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP mode for instances. Only applicable in the App Engine flexible environment.
enum NetworkInstanceIpMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  instanceIpModeUnspecified("INSTANCE_IP_MODE_UNSPECIFIED"),
  external("EXTERNAL"),
  internal("INTERNAL");

  static NetworkInstanceIpMode fromValue(String value) => switch (value) {
    "INSTANCE_IP_MODE_UNSPECIFIED" => .instanceIpModeUnspecified,
    "EXTERNAL" => .external,
    "INTERNAL" => .internal,
    _ => throw ArgumentError('Unknown NetworkInstanceIpMode value: $value'),
  };
}
