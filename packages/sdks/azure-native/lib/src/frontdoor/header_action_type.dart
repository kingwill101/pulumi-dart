import 'package:pulumi/pulumi.dart' as pulumi;

/// Which type of manipulation to apply to the header.
enum HeaderActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  append("Append"),
  delete("Delete"),
  overwrite("Overwrite");

  static HeaderActionType fromValue(String value) => switch (value) {
    "Append" => .append,
    "Delete" => .delete,
    "Overwrite" => .overwrite,
    _ => throw ArgumentError('Unknown HeaderActionType value: $value'),
  };
}
