import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode for Target connectivity.
enum IscsiTargetAclMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDynamic("Dynamic"),
  valueStatic("Static");

  static IscsiTargetAclMode fromValue(String value) => switch (value) {
    "Dynamic" => .valueDynamic,
    "Static" => .valueStatic,
    _ => throw ArgumentError('Unknown IscsiTargetAclMode value: $value'),
  };
}
