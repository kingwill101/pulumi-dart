import 'package:pulumi/pulumi.dart' as pulumi;

/// When the client presents an invalid certificate or no certificate to the load balancer, the `client_validation_mode` specifies how the client connection is handled. Required if the policy is to be used with the external HTTPS load balancing. For Traffic Director it must be empty.
enum MTLSPolicyClientValidationModeNetworksecurityV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  clientValidationModeUnspecified("CLIENT_VALIDATION_MODE_UNSPECIFIED"),
  allowInvalidOrMissingClientCert("ALLOW_INVALID_OR_MISSING_CLIENT_CERT"),
  rejectInvalid("REJECT_INVALID");

  static MTLSPolicyClientValidationModeNetworksecurityV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "CLIENT_VALIDATION_MODE_UNSPECIFIED" => .clientValidationModeUnspecified,
    "ALLOW_INVALID_OR_MISSING_CLIENT_CERT" => .allowInvalidOrMissingClientCert,
    "REJECT_INVALID" => .rejectInvalid,
    _ => throw ArgumentError(
      'Unknown MTLSPolicyClientValidationModeNetworksecurityV1beta1 value: $value',
    ),
  };
}
