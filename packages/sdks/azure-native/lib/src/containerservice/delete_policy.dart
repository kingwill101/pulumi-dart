import 'package:pulumi/pulumi.dart' as pulumi;

/// Delete options of a namespace.
enum DeletePolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueKeep("Keep"),
  valueDelete("Delete");

  static DeletePolicy fromValue(String value) => switch (value) {
    "Keep" => .valueKeep,
    "Delete" => .valueDelete,
    _ => throw ArgumentError('Unknown DeletePolicy value: $value'),
  };
}
