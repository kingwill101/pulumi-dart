import 'package:pulumi/pulumi.dart' as pulumi;

/// The operator to use for the node resources specified in the `values` parameter.
enum SchedulingNodeAffinityOperatorVmmigrationV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  operatorUnspecified("OPERATOR_UNSPECIFIED"),
  in_("IN"),
  notIn("NOT_IN");

  static SchedulingNodeAffinityOperatorVmmigrationV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "OPERATOR_UNSPECIFIED" => .operatorUnspecified,
    "IN" => .in_,
    "NOT_IN" => .notIn,
    _ => throw ArgumentError(
      'Unknown SchedulingNodeAffinityOperatorVmmigrationV1alpha1 value: $value',
    ),
  };
}
