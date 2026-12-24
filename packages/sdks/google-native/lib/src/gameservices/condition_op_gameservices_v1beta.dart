import 'package:pulumi/pulumi.dart' as pulumi;

/// An operator to apply the subject with.
enum ConditionOpGameservicesV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noOp("NO_OP"),
  equals("EQUALS"),
  notEquals("NOT_EQUALS"),
  in_("IN"),
  notIn("NOT_IN"),
  discharged("DISCHARGED");

  static ConditionOpGameservicesV1beta fromValue(String value) =>
      switch (value) {
        "NO_OP" => .noOp,
        "EQUALS" => .equals,
        "NOT_EQUALS" => .notEquals,
        "IN" => .in_,
        "NOT_IN" => .notIn,
        "DISCHARGED" => .discharged,
        _ => throw ArgumentError(
          'Unknown ConditionOpGameservicesV1beta value: $value',
        ),
      };
}
