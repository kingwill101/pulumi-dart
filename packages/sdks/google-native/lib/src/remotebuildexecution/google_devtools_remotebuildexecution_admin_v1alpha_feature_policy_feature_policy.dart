import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy of the feature.
enum GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyFeaturePolicy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  policyUnspecified("POLICY_UNSPECIFIED"),
  allowed("ALLOWED"),
  forbidden("FORBIDDEN"),
  restricted("RESTRICTED");

  static GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyFeaturePolicy
  fromValue(String value) => switch (value) {
    "POLICY_UNSPECIFIED" => .policyUnspecified,
    "ALLOWED" => .allowed,
    "FORBIDDEN" => .forbidden,
    "RESTRICTED" => .restricted,
    _ => throw ArgumentError(
      'Unknown GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyFeaturePolicy value: $value',
    ),
  };
}
