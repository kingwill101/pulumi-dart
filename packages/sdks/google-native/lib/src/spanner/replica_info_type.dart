import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of replica.
enum ReplicaInfoType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  readWrite("READ_WRITE"),
  readOnly("READ_ONLY"),
  witness("WITNESS");

  static ReplicaInfoType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "READ_WRITE" => .readWrite,
    "READ_ONLY" => .readOnly,
    "WITNESS" => .witness,
    _ => throw ArgumentError('Unknown ReplicaInfoType value: $value'),
  };
}
