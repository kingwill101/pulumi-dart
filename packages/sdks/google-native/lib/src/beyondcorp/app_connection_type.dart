import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of network connectivity used by the AppConnection.
enum AppConnectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  tcpProxy("TCP_PROXY");

  static AppConnectionType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "TCP_PROXY" => .tcpProxy,
    _ => throw ArgumentError('Unknown AppConnectionType value: $value'),
  };
}
