import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the node.
enum DataflowGraphNodeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  source("Source"),
  graph("Graph"),
  destination("Destination");

  static DataflowGraphNodeType fromValue(String value) => switch (value) {
    "Source" => .source,
    "Graph" => .graph,
    "Destination" => .destination,
    _ => throw ArgumentError('Unknown DataflowGraphNodeType value: $value'),
  };
}
