// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_authentication_strength_policy_authentication_strength_policy_args_doc}
/// The set of arguments for AuthenticationStrengthPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_authentication_strength_policy_authentication_strength_policy_args_doc}
class const AuthenticationStrengthPolicyArgs({
  /// List of allowed authentication methods for this authentication strength policy.
  required final pulumi.Input<List<String>> allowedCombinations,

  /// The description for this authentication strength policy.
  final pulumi.Input<String?>? description,

  /// The friendly name for this authentication strength policy.
  required final pulumi.Input<String> displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedCombinations': allowedCombinations,
      'description': ?description,
      'displayName': displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCombinations: pulumi.decodeInput(
        map['allowedCombinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
    );
  }
}
