import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. op specifies the operation to perform.
enum TransformationRuleActionOp(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  opUnspecified("OP_UNSPECIFIED"),
  remove("REMOVE"),
  move("MOVE"),
  copy("COPY"),
  add("ADD"),
  test("TEST"),
  replace("REPLACE");

  static TransformationRuleActionOp fromValue(String value) => switch (value) {
    "OP_UNSPECIFIED" => .opUnspecified,
    "REMOVE" => .remove,
    "MOVE" => .move,
    "COPY" => .copy,
    "ADD" => .add,
    "TEST" => .test,
    "REPLACE" => .replace,
    _ => throw ArgumentError(
      'Unknown TransformationRuleActionOp value: $value',
    ),
  };
}
