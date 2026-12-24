import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of operation.
enum OperationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  source("Source"),
  destination("Destination"),
  builtInTransformation("BuiltInTransformation");

  static OperationType fromValue(String value) => switch (value) {
    "Source" => .source,
    "Destination" => .destination,
    "BuiltInTransformation" => .builtInTransformation,
    _ => throw ArgumentError('Unknown OperationType value: $value'),
  };
}
