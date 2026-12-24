import 'package:pulumi/pulumi.dart' as pulumi;

/// The routing types that are supported for resource requests.
enum ResourceTypeRouting(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueProxy("Proxy"),
  valueProxyCache("Proxy,Cache");

  static ResourceTypeRouting fromValue(String value) => switch (value) {
    "Proxy" => .valueProxy,
    "Proxy,Cache" => .valueProxyCache,
    _ => throw ArgumentError('Unknown ResourceTypeRouting value: $value'),
  };
}
