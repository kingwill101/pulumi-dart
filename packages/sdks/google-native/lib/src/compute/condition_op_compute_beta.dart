import 'package:pulumi/pulumi.dart' as pulumi;

/// This is deprecated and has no effect. Do not use.
enum ConditionOpComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  discharged("DISCHARGED"),
  equals("EQUALS"),
  in_("IN"),
  notEquals("NOT_EQUALS"),
  notIn("NOT_IN"),
  noOp("NO_OP");

  static ConditionOpComputeBeta fromValue(String value) => switch (value) {
    "DISCHARGED" => .discharged,
    "EQUALS" => .equals,
    "IN" => .in_,
    "NOT_EQUALS" => .notEquals,
    "NOT_IN" => .notIn,
    "NO_OP" => .noOp,
    _ => throw ArgumentError('Unknown ConditionOpComputeBeta value: $value'),
  };
}
