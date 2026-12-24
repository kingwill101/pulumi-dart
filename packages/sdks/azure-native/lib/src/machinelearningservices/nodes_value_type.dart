import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Type of the Nodes value
enum NodesValueType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  all("All");

  static NodesValueType fromValue(String value) => switch (value) {
    "All" => .all,
    _ => throw ArgumentError('Unknown NodesValueType value: $value'),
  };
}
