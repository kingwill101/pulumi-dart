import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the connectivity type of a network structure policy
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHubAndSpokeTopology("HubAndSpokeTopology"),
  valueMeshTopology("MeshTopology");

  static Type fromValue(String value) => switch (value) {
    "HubAndSpokeTopology" => .valueHubAndSpokeTopology,
    "MeshTopology" => .valueMeshTopology,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
