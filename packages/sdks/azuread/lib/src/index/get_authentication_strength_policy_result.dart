// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_authentication_strength_policy_combination_configuration.dart';

/// Result data returned by getAuthenticationStrengthPolicy.
class const GetAuthenticationStrengthPolicyResult({
  /// A list of allowed authentication methods combinations for this authentication strength policy.
  final List<String>? allowedCombinations,

  /// A list of `combinationConfigurations` blocks as documented below, which further constrain the allowed combinations for this policy.
  final List<GetAuthenticationStrengthPolicyCombinationConfiguration>?
  combinationConfigurations,

  /// The description of this authentication strength policy.
  final String? description,

  /// The display name of this authentication strength policy.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The object ID of this combination configuration.
  final String? objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedCombinations': ?allowedCombinations,
      'combinationConfigurations': ?switch (combinationConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAuthenticationStrengthPolicyCombinationConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'objectId': ?objectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCombinations: pulumi.decodeOptional(
        map['allowedCombinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      combinationConfigurations: pulumi.decodeOptional(
        map['combinationConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthenticationStrengthPolicyCombinationConfiguration.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
    );
  }
}
