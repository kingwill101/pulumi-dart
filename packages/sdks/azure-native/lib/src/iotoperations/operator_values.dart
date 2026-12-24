import 'package:pulumi/pulumi.dart' as pulumi;

/// operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
enum OperatorValues(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  in_("In"),
  notIn("NotIn"),
  exists("Exists"),
  doesNotExist("DoesNotExist");

  static OperatorValues fromValue(String value) => switch (value) {
    "In" => .in_,
    "NotIn" => .notIn,
    "Exists" => .exists,
    "DoesNotExist" => .doesNotExist,
    _ => throw ArgumentError('Unknown OperatorValues value: $value'),
  };
}
