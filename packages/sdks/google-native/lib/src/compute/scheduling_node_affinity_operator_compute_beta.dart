import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the operation of node selection. Valid operators are IN for affinity and NOT_IN for anti-affinity.
enum SchedulingNodeAffinityOperatorComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  in_("IN"),
  notIn("NOT_IN"),
  operatorUnspecified("OPERATOR_UNSPECIFIED");

  static SchedulingNodeAffinityOperatorComputeBeta fromValue(String value) =>
      switch (value) {
        "IN" => .in_,
        "NOT_IN" => .notIn,
        "OPERATOR_UNSPECIFIED" => .operatorUnspecified,
        _ => throw ArgumentError(
          'Unknown SchedulingNodeAffinityOperatorComputeBeta value: $value',
        ),
      };
}
