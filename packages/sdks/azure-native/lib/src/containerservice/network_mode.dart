import 'package:pulumi/pulumi.dart' as pulumi;

/// The network mode Azure CNI is configured with. This cannot be specified if networkPlugin is anything other than 'azure'.
enum NetworkMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTransparent("transparent"),
  valueBridge("bridge");

  static NetworkMode fromValue(String value) => switch (value) {
    "transparent" => .valueTransparent,
    "bridge" => .valueBridge,
    _ => throw ArgumentError('Unknown NetworkMode value: $value'),
  };
}
