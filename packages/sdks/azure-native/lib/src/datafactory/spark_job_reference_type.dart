import 'package:pulumi/pulumi.dart' as pulumi;

/// Synapse spark job reference type.
enum SparkJobReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sparkJobDefinitionReference("SparkJobDefinitionReference");

  static SparkJobReferenceType fromValue(String value) => switch (value) {
    "SparkJobDefinitionReference" => .sparkJobDefinitionReference,
    _ => throw ArgumentError('Unknown SparkJobReferenceType value: $value'),
  };
}
