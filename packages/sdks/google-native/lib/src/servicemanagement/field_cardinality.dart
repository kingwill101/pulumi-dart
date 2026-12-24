import 'package:pulumi/pulumi.dart' as pulumi;

/// The field cardinality.
enum FieldCardinality(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cardinalityUnknown("CARDINALITY_UNKNOWN"),
  cardinalityOptional("CARDINALITY_OPTIONAL"),
  cardinalityRequired("CARDINALITY_REQUIRED"),
  cardinalityRepeated("CARDINALITY_REPEATED");

  static FieldCardinality fromValue(String value) => switch (value) {
    "CARDINALITY_UNKNOWN" => .cardinalityUnknown,
    "CARDINALITY_OPTIONAL" => .cardinalityOptional,
    "CARDINALITY_REQUIRED" => .cardinalityRequired,
    "CARDINALITY_REPEATED" => .cardinalityRepeated,
    _ => throw ArgumentError('Unknown FieldCardinality value: $value'),
  };
}
