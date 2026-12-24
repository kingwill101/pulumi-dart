import 'package:pulumi/pulumi.dart' as pulumi;

/// Comparison operator used for uptime evaluation.
enum WindowUptimeCriteriaComparator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lessThan("lt"),
  greaterThan("gt"),
  lessThanOrEqual("lte"),
  greaterThanOrEqual("gte");

  static WindowUptimeCriteriaComparator fromValue(String value) =>
      switch (value) {
        "lt" => .lessThan,
        "gt" => .greaterThan,
        "lte" => .lessThanOrEqual,
        "gte" => .greaterThanOrEqual,
        _ => throw ArgumentError(
          'Unknown WindowUptimeCriteriaComparator value: $value',
        ),
      };
}
