// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_authentication_strength_policy_fido2_combination_configuration_authentication_strength_policy_fido2_combination_configuration_args_doc}
/// The set of arguments for AuthenticationStrengthPolicyFido2CombinationConfiguration.
/// {@endtemplate}
/// {@macro pulumi_index_authentication_strength_policy_fido2_combination_configuration_authentication_strength_policy_fido2_combination_configuration_args_doc}
class const AuthenticationStrengthPolicyFido2CombinationConfigurationArgs({
  /// A set of Authenticator Attestation GUIDs (AAGUIDs) allowed to satisfy the `fido2` combination.
  required final pulumi.Input<List<String>> allowedAaguids,

  /// The object ID of the authentication strength policy to which this combination configuration applies. Changing this field forces a new resource to be created.
  ///
  /// &gt; The associated authentication strength policy must specify `fido2` in its `allowedCombinations`, otherwise the API rejects the combination configuration.
  required final pulumi.Input<String> authenticationStrengthPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAaguids': allowedAaguids,
      'authenticationStrengthPolicyId': authenticationStrengthPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAaguids: pulumi.decodeInput(
        map['allowedAaguids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authenticationStrengthPolicyId: pulumi.decodeInput(
        map['authenticationStrengthPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
