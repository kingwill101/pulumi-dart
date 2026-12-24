import 'package:pulumi/pulumi.dart' as pulumi;

/// Data flow reference type.
enum DataFlowReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dataFlowReference("DataFlowReference");

  static DataFlowReferenceType fromValue(String value) => switch (value) {
    "DataFlowReference" => .dataFlowReference,
    _ => throw ArgumentError('Unknown DataFlowReferenceType value: $value'),
  };
}
