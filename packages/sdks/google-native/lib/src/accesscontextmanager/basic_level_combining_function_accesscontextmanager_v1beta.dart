import 'package:pulumi/pulumi.dart' as pulumi;

/// How the `conditions` list should be combined to determine if a request is granted this `AccessLevel`. If AND is used, each `Condition` in `conditions` must be satisfied for the `AccessLevel` to be applied. If OR is used, at least one `Condition` in `conditions` must be satisfied for the `AccessLevel` to be applied. Default behavior is AND.
enum BasicLevelCombiningFunctionAccesscontextmanagerV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  and("AND"),
  or("OR");

  static BasicLevelCombiningFunctionAccesscontextmanagerV1beta fromValue(
    String value,
  ) => switch (value) {
    "AND" => .and,
    "OR" => .or,
    _ => throw ArgumentError(
      'Unknown BasicLevelCombiningFunctionAccesscontextmanagerV1beta value: $value',
    ),
  };
}
