import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes operator to be matched
enum RequestSchemeMatchConditionParametersOperator(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  equal("Equal");

  static RequestSchemeMatchConditionParametersOperator fromValue(
    String value,
  ) => switch (value) {
    "Equal" => .equal,
    _ => throw ArgumentError(
      'Unknown RequestSchemeMatchConditionParametersOperator value: $value',
    ),
  };
}
