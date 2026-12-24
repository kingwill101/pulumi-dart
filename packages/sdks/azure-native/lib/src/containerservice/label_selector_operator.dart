import 'package:pulumi/pulumi.dart' as pulumi;

/// operator represents a key's relationship to a set of values. Valid operators are In, NotIn, Exists and DoesNotExist.
enum LabelSelectorOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  in_("In"),
  notIn("NotIn"),
  exists("Exists"),
  doesNotExist("DoesNotExist");

  static LabelSelectorOperator fromValue(String value) => switch (value) {
    "In" => .in_,
    "NotIn" => .notIn,
    "Exists" => .exists,
    "DoesNotExist" => .doesNotExist,
    _ => throw ArgumentError('Unknown LabelSelectorOperator value: $value'),
  };
}
