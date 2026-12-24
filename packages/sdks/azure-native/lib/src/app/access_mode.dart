import 'package:pulumi/pulumi.dart' as pulumi;

/// Access mode for storage
enum AccessMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueReadOnly("ReadOnly"),
  valueReadWrite("ReadWrite");

  static AccessMode fromValue(String value) => switch (value) {
    "ReadOnly" => .valueReadOnly,
    "ReadWrite" => .valueReadWrite,
    _ => throw ArgumentError('Unknown AccessMode value: $value'),
  };
}
