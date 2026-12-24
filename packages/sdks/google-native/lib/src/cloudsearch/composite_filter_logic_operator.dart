import 'package:pulumi/pulumi.dart' as pulumi;

/// The logic operator of the sub filter.
enum CompositeFilterLogicOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  and("AND"),
  or("OR"),
  not("NOT");

  static CompositeFilterLogicOperator fromValue(String value) =>
      switch (value) {
        "AND" => .and,
        "OR" => .or,
        "NOT" => .not,
        _ => throw ArgumentError(
          'Unknown CompositeFilterLogicOperator value: $value',
        ),
      };
}
