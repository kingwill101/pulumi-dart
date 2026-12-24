import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. API Proxy type supported by the environment. The type can be set when creating the Environment and cannot be changed.
enum EnvironmentApiProxyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  apiProxyTypeUnspecified("API_PROXY_TYPE_UNSPECIFIED"),
  programmable("PROGRAMMABLE"),
  configurable("CONFIGURABLE");

  static EnvironmentApiProxyType fromValue(String value) => switch (value) {
    "API_PROXY_TYPE_UNSPECIFIED" => .apiProxyTypeUnspecified,
    "PROGRAMMABLE" => .programmable,
    "CONFIGURABLE" => .configurable,
    _ => throw ArgumentError('Unknown EnvironmentApiProxyType value: $value'),
  };
}
