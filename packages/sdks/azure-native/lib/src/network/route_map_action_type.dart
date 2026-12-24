import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of action to be taken. Supported types are 'Remove', 'Add', 'Replace', and 'Drop.'
enum RouteMapActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueRemove("Remove"),
  valueAdd("Add"),
  valueReplace("Replace"),
  valueDrop("Drop");

  static RouteMapActionType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Remove" => .valueRemove,
    "Add" => .valueAdd,
    "Replace" => .valueReplace,
    "Drop" => .valueDrop,
    _ => throw ArgumentError('Unknown RouteMapActionType value: $value'),
  };
}
