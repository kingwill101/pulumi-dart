// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AuthenticationStrengthPolicyX509CombinationConfiguration resources.
class const AuthenticationStrengthPolicyX509CombinationConfigurationState({
  /// A set of allowed certificate issuer subject key identifier (SKI) values. At least one of `allowedIssuerSkis` or `allowedPolicyOids` must be specified.
  final pulumi.Input<List<String>?>? allowedIssuerSkis,

  /// A set of allowed certificate policy OIDs. At least one of `allowedIssuerSkis` or `allowedPolicyOids` must be specified.
  final pulumi.Input<List<String>?>? allowedPolicyOids,

  /// A set of x509 certificate authentication method combinations this configuration applies to. Possible values are `x509CertificateSingleFactor` and `x509CertificateMultiFactor`.
  final pulumi.Input<List<String>?>? appliesToCombinations,

  /// The object ID of the authentication strength policy to which this combination configuration applies. Changing this field forces a new resource to be created.
  ///
  /// &gt; Each combination specified in `appliesToCombinations` must also be specified in the `allowedCombinations` of the associated authentication strength policy, otherwise the API rejects the combination configuration.
  final pulumi.Input<String?>? authenticationStrengthPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIssuerSkis': ?allowedIssuerSkis,
      'allowedPolicyOids': ?allowedPolicyOids,
      'appliesToCombinations': ?appliesToCombinations,
      'authenticationStrengthPolicyId': ?authenticationStrengthPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIssuerSkis: pulumi.decodeOptionalInput(
        map['allowedIssuerSkis'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedPolicyOids: pulumi.decodeOptionalInput(
        map['allowedPolicyOids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appliesToCombinations: pulumi.decodeOptionalInput(
        map['appliesToCombinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authenticationStrengthPolicyId: pulumi.decodeOptionalInput(
        map['authenticationStrengthPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
