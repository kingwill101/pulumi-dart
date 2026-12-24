import 'package:pulumi/pulumi.dart' as pulumi;

/// Action to perform
enum HeaderAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  append("Append"),
  overwrite("Overwrite"),
  delete("Delete");

  static HeaderAction fromValue(String value) => switch (value) {
    "Append" => .append,
    "Overwrite" => .overwrite,
    "Delete" => .delete,
    _ => throw ArgumentError('Unknown HeaderAction value: $value'),
  };
}
