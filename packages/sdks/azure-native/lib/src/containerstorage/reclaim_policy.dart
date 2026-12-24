import 'package:pulumi/pulumi.dart' as pulumi;

/// ReclaimPolicy defines what happens to the backend storage when StoragePool is deleted
enum ReclaimPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  delete("Delete"),
  retain("Retain");

  static ReclaimPolicy fromValue(String value) => switch (value) {
    "Delete" => .delete,
    "Retain" => .retain,
    _ => throw ArgumentError('Unknown ReclaimPolicy value: $value'),
  };
}
