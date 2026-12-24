// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AuthenticationStrengthPolicyFido2CombinationConfiguration resources.
class const AuthenticationStrengthPolicyFido2CombinationConfigurationState({
  /// A set of Authenticator Attestation GUIDs (AAGUIDs) allowed to satisfy the `fido2` combination.
  final pulumi.Input<List<String>?>? allowedAaguids,

  /// The object ID of the authentication strength policy to which this combination configuration applies. Changing this field forces a new resource to be created.
  ///
  /// &gt; The associated authentication strength policy must specify `fido2` in its `allowedCombinations`, otherwise the API rejects the combination configuration.
  final pulumi.Input<String?>? authenticationStrengthPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAaguids': ?allowedAaguids,
      'authenticationStrengthPolicyId': ?authenticationStrengthPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAaguids: pulumi.decodeOptionalInput(
        map['allowedAaguids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authenticationStrengthPolicyId: pulumi.decodeOptionalInput(
        map['authenticationStrengthPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
