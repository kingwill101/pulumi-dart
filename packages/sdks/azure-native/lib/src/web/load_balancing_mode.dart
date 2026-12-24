import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies which endpoints to serve internally in the Virtual Network for the App Service Environment.
enum LoadBalancingMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  web("Web"),
  publishing("Publishing"),
  webPublishing("Web, Publishing");

  static LoadBalancingMode fromValue(String value) => switch (value) {
    "None" => .none,
    "Web" => .web,
    "Publishing" => .publishing,
    "Web, Publishing" => .webPublishing,
    _ => throw ArgumentError('Unknown LoadBalancingMode value: $value'),
  };
}
