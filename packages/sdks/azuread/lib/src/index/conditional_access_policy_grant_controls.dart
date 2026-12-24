// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConditionalAccessPolicyGrantControls({
  /// ID of an Authentication Strength Policy to use in this policy. When using a hard-coded ID, the UUID value should be prefixed with: `/policies/authenticationStrengthPolicies/`.
  final pulumi.Input<String?>? authenticationStrengthPolicyId,

  /// List of built-in controls required by the policy. Possible values are: `block`, `mfa`, `approvedApplication`, `compliantApplication`, `compliantDevice`, `domainJoinedDevice`, `passwordChange` or `unknownFutureValue`.
  final pulumi.Input<List<String>?>? builtInControls,

  /// List of custom controls IDs required by the policy.
  final pulumi.Input<List<String>?>? customAuthenticationFactors,

  /// Defines the relationship of the grant controls. Possible values are: `AND`, `OR`.
  required final pulumi.Input<String> operator,

  /// List of terms of use IDs required by the policy.
  ///
  /// &gt; At least one of `authenticationStrengthPolicyId`, `builtInControls` or `termsOfUse` must be specified.
  final pulumi.Input<List<String>?>? termsOfUses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationStrengthPolicyId': ?authenticationStrengthPolicyId,
      'builtInControls': ?builtInControls,
      'customAuthenticationFactors': ?customAuthenticationFactors,
      'operator': operator,
      'termsOfUses': ?termsOfUses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationStrengthPolicyId: pulumi.decodeOptionalInput(
        map['authenticationStrengthPolicyId'],
        pulumi.decodeString,
      ),
      builtInControls: pulumi.decodeOptionalInput(
        map['builtInControls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customAuthenticationFactors: pulumi.decodeOptionalInput(
        map['customAuthenticationFactors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      termsOfUses: pulumi.decodeOptionalInput(
        map['termsOfUses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
