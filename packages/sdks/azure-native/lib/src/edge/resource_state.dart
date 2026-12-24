import 'package:pulumi/pulumi.dart' as pulumi;

/// State of resource
enum ResourceState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  active("active"),
  inactive("inactive");

  static ResourceState fromValue(String value) => switch (value) {
    "active" => .active,
    "inactive" => .inactive,
    _ => throw ArgumentError('Unknown ResourceState value: $value'),
  };
}
