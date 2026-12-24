import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum StatusType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  active("Active"),
  inactive("Inactive");

  static StatusType fromValue(String value) => switch (value) {
    "Active" => .active,
    "Inactive" => .inactive,
    _ => throw ArgumentError('Unknown StatusType value: $value'),
  };
}
