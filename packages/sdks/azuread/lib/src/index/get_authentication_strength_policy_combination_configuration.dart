// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAuthenticationStrengthPolicyCombinationConfiguration({
  /// A list of AAGUIDs allowed by this combination configuration. Only populated when `type` is `fido2CombinationConfiguration`.
  required final pulumi.Input<List<String>> allowedAaguids,

  /// A list of allowed certificate issuer subject key identifier values. Only populated when `type` is `x509CertificateCombinationConfiguration`.
  required final pulumi.Input<List<String>> allowedIssuerSkis,

  /// A list of allowed certificate policy OIDs. Only populated when `type` is `x509CertificateCombinationConfiguration`.
  required final pulumi.Input<List<String>> allowedPolicyOids,

  /// A list of authentication method combinations this configuration applies to, for example `fido2` or `x509CertificateSingleFactor`. This is distinct from `type`, which identifies the kind of combination configuration.
  required final pulumi.Input<List<String>> appliesToCombinations,

  /// The object ID of the authentication strength policy.
  ///
  /// &gt; One of `displayName` or `objectId` must be specified.
  ///
  /// &gt; **Tip** Display names are expected to be unique within a tenant, however this is not guaranteed by the API. Specify `objectId` where you need to be certain of matching a specific policy.
  required final pulumi.Input<String> objectId,

  /// The type of this combination configuration, either `fido2CombinationConfiguration` or `x509CertificateCombinationConfiguration`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAaguids': allowedAaguids,
      'allowedIssuerSkis': allowedIssuerSkis,
      'allowedPolicyOids': allowedPolicyOids,
      'appliesToCombinations': appliesToCombinations,
      'objectId': objectId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAaguids: pulumi.decodeInput(
        map['allowedAaguids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedIssuerSkis: pulumi.decodeInput(
        map['allowedIssuerSkis'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedPolicyOids: pulumi.decodeInput(
        map['allowedPolicyOids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appliesToCombinations: pulumi.decodeInput(
        map['appliesToCombinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
