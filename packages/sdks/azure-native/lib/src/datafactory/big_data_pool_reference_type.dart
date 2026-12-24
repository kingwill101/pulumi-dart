import 'package:pulumi/pulumi.dart' as pulumi;

/// Big data pool reference type.
enum BigDataPoolReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bigDataPoolReference("BigDataPoolReference");

  static BigDataPoolReferenceType fromValue(String value) => switch (value) {
    "BigDataPoolReference" => .bigDataPoolReference,
    _ => throw ArgumentError('Unknown BigDataPoolReferenceType value: $value'),
  };
}
