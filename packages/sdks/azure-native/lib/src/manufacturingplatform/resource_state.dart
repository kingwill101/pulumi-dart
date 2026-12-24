import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the resource
enum ResourceState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  active("Active"),
  inactive("Inactive");

  static ResourceState fromValue(String value) => switch (value) {
    "Active" => .active,
    "Inactive" => .inactive,
    _ => throw ArgumentError('Unknown ResourceState value: $value'),
  };
}
