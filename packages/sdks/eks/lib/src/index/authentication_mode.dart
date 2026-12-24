import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication mode of the cluster. Valid values are `CONFIG_MAP`, `API` or `API_AND_CONFIG_MAP`.
///
/// See for more details:
/// https://docs.aws.amazon.com/eks/latest/userguide/grant-k8s-access.html#set-cam
enum AuthenticationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  configMap("CONFIG_MAP"),
  api("API"),
  apiAndConfigMap("API_AND_CONFIG_MAP");

  static AuthenticationMode fromValue(String value) => switch (value) {
    "CONFIG_MAP" => .configMap,
    "API" => .api,
    "API_AND_CONFIG_MAP" => .apiAndConfigMap,
    _ => throw ArgumentError('Unknown AuthenticationMode value: $value'),
  };
}
