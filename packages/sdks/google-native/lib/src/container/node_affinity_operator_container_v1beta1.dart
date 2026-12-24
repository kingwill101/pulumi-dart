import 'package:pulumi/pulumi.dart' as pulumi;

/// Operator for NodeAffinity.
enum NodeAffinityOperatorContainerV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  operatorUnspecified("OPERATOR_UNSPECIFIED"),
  in_("IN"),
  notIn("NOT_IN");

  static NodeAffinityOperatorContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "OPERATOR_UNSPECIFIED" => .operatorUnspecified,
        "IN" => .in_,
        "NOT_IN" => .notIn,
        _ => throw ArgumentError(
          'Unknown NodeAffinityOperatorContainerV1beta1 value: $value',
        ),
      };
}
