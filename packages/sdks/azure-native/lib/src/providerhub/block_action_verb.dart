import 'package:pulumi/pulumi.dart' as pulumi;

/// The action verb that will be blocked when the resource group is locked during move.
enum BlockActionVerb(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  read("Read"),
  write("Write"),
  action("Action"),
  delete("Delete"),
  unrecognized("Unrecognized");

  static BlockActionVerb fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Read" => .read,
    "Write" => .write,
    "Action" => .action,
    "Delete" => .delete,
    "Unrecognized" => .unrecognized,
    _ => throw ArgumentError('Unknown BlockActionVerb value: $value'),
  };
}
