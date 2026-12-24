import 'package:pulumi/pulumi.dart' as pulumi;

/// Activity state. This is an optional property and if not provided, the state will be Active by default.
enum ActivityState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  active("Active"),
  inactive("Inactive");

  static ActivityState fromValue(String value) => switch (value) {
    "Active" => .active,
    "Inactive" => .inactive,
    _ => throw ArgumentError('Unknown ActivityState value: $value'),
  };
}
