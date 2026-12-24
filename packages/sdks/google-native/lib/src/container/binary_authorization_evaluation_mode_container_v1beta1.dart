import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode of operation for binauthz policy evaluation. If unspecified, defaults to DISABLED.
enum BinaryAuthorizationEvaluationModeContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  evaluationModeUnspecified("EVALUATION_MODE_UNSPECIFIED"),
  disabled("DISABLED"),
  projectSingletonPolicyEnforce("PROJECT_SINGLETON_POLICY_ENFORCE"),
  policyBindings("POLICY_BINDINGS"),
  policyBindingsAndProjectSingletonPolicyEnforce(
    "POLICY_BINDINGS_AND_PROJECT_SINGLETON_POLICY_ENFORCE",
  );

  static BinaryAuthorizationEvaluationModeContainerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "EVALUATION_MODE_UNSPECIFIED" => .evaluationModeUnspecified,
    "DISABLED" => .disabled,
    "PROJECT_SINGLETON_POLICY_ENFORCE" => .projectSingletonPolicyEnforce,
    "POLICY_BINDINGS" => .policyBindings,
    "POLICY_BINDINGS_AND_PROJECT_SINGLETON_POLICY_ENFORCE" =>
      .policyBindingsAndProjectSingletonPolicyEnforce,
    _ => throw ArgumentError(
      'Unknown BinaryAuthorizationEvaluationModeContainerV1beta1 value: $value',
    ),
  };
}
