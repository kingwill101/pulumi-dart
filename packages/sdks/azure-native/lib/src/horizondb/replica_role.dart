import 'package:pulumi/pulumi.dart' as pulumi;

/// Role of the replica.
enum ReplicaRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  read("Read"),
  readWrite("ReadWrite");

  static ReplicaRole fromValue(String value) => switch (value) {
    "Read" => .read,
    "ReadWrite" => .readWrite,
    _ => throw ArgumentError('Unknown ReplicaRole value: $value'),
  };
}
