import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of connection via linked service or dataset.
enum ConnectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  linkedservicetype("linkedservicetype");

  static ConnectionType fromValue(String value) => switch (value) {
    "linkedservicetype" => .linkedservicetype,
    _ => throw ArgumentError('Unknown ConnectionType value: $value'),
  };
}
