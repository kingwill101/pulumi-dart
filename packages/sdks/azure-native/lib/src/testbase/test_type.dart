import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the test.
enum TestType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOutOfBoxTest("OutOfBoxTest"),
  valueFunctionalTest("FunctionalTest"),
  valueFlowDrivenTest("FlowDrivenTest");

  static TestType fromValue(String value) => switch (value) {
    "OutOfBoxTest" => .valueOutOfBoxTest,
    "FunctionalTest" => .valueFunctionalTest,
    "FlowDrivenTest" => .valueFlowDrivenTest,
    _ => throw ArgumentError('Unknown TestType value: $value'),
  };
}
