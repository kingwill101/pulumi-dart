import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines whether this link is supposed to create or delete instances if Link is NOT Reference Only.
enum InstanceOperationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUpsert("Upsert"),
  valueDelete("Delete");

  static InstanceOperationType fromValue(String value) => switch (value) {
    "Upsert" => .valueUpsert,
    "Delete" => .valueDelete,
    _ => throw ArgumentError('Unknown InstanceOperationType value: $value'),
  };
}
