import 'package:pulumi/pulumi.dart' as pulumi;

/// Routing Choice defines the kind of network routing opted by the user.
enum RoutingChoice(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftRouting("MicrosoftRouting"),
  valueInternetRouting("InternetRouting");

  static RoutingChoice fromValue(String value) => switch (value) {
    "MicrosoftRouting" => .valueMicrosoftRouting,
    "InternetRouting" => .valueInternetRouting,
    _ => throw ArgumentError('Unknown RoutingChoice value: $value'),
  };
}
