import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines what this IP filter will be used for. This is to support IP filtering on proxies.
enum IpFilterTag(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  xffProxy("XffProxy"),
  serviceTag("ServiceTag");

  static IpFilterTag fromValue(String value) => switch (value) {
    "Default" => .default_,
    "XffProxy" => .xffProxy,
    "ServiceTag" => .serviceTag,
    _ => throw ArgumentError('Unknown IpFilterTag value: $value'),
  };
}
