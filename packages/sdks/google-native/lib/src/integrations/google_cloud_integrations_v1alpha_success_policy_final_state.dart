import 'package:pulumi/pulumi.dart' as pulumi;

/// State to which the execution snapshot status will be set if the task succeeds.
enum GoogleCloudIntegrationsV1alphaSuccessPolicyFinalState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  finalStateUnspecified("FINAL_STATE_UNSPECIFIED"),
  succeeded("SUCCEEDED"),
  suspended("SUSPENDED");

  static GoogleCloudIntegrationsV1alphaSuccessPolicyFinalState fromValue(
    String value,
  ) => switch (value) {
    "FINAL_STATE_UNSPECIFIED" => .finalStateUnspecified,
    "SUCCEEDED" => .succeeded,
    "SUSPENDED" => .suspended,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaSuccessPolicyFinalState value: $value',
    ),
  };
}
