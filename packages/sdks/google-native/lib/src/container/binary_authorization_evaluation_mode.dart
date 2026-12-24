import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode of operation for binauthz policy evaluation. If unspecified, defaults to DISABLED.
enum BinaryAuthorizationEvaluationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  evaluationModeUnspecified("EVALUATION_MODE_UNSPECIFIED"),
  disabled("DISABLED"),
  projectSingletonPolicyEnforce("PROJECT_SINGLETON_POLICY_ENFORCE");

  static BinaryAuthorizationEvaluationMode fromValue(String value) =>
      switch (value) {
        "EVALUATION_MODE_UNSPECIFIED" => .evaluationModeUnspecified,
        "DISABLED" => .disabled,
        "PROJECT_SINGLETON_POLICY_ENFORCE" => .projectSingletonPolicyEnforce,
        _ => throw ArgumentError(
          'Unknown BinaryAuthorizationEvaluationMode value: $value',
        ),
      };
}
