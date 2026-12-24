import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Mode of operation for binauthz policy evaluation.
enum BinaryAuthorizationConfigEvaluationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  evaluationModeUnspecified("EVALUATION_MODE_UNSPECIFIED"),
  disabled("DISABLED"),
  policyBindings("POLICY_BINDINGS");

  static BinaryAuthorizationConfigEvaluationMode fromValue(String value) =>
      switch (value) {
        "EVALUATION_MODE_UNSPECIFIED" => .evaluationModeUnspecified,
        "DISABLED" => .disabled,
        "POLICY_BINDINGS" => .policyBindings,
        _ => throw ArgumentError(
          'Unknown BinaryAuthorizationConfigEvaluationMode value: $value',
        ),
      };
}
