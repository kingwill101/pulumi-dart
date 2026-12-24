import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the schema
enum SchemaStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNew("New"),
  valueApproved("Approved");

  static SchemaStatus fromValue(String value) => switch (value) {
    "New" => .valueNew,
    "Approved" => .valueApproved,
    _ => throw ArgumentError('Unknown SchemaStatus value: $value'),
  };
}
