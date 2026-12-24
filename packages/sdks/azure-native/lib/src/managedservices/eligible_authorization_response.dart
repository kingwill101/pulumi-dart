// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'just_in_time_access_policy_response.dart';

/// The Azure Active Directory principal identifier, Azure built-in role, and just-in-time access policy that describes the just-in-time access the principal will receive on the delegated resource in the managed tenant.
class const EligibleAuthorizationResponse({
  /// The just-in-time access policy setting.
  final pulumi.Input<JustInTimeAccessPolicyResponse?>? justInTimeAccessPolicy,

  /// The identifier of the Azure Active Directory principal.
  required final pulumi.Input<String> principalId,

  /// The display name of the Azure Active Directory principal.
  final pulumi.Input<String?>? principalIdDisplayName,

  /// The identifier of the Azure built-in role that defines the permissions that the Azure Active Directory principal will have on the projected scope.
  required final pulumi.Input<String> roleDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'justInTimeAccessPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            JustInTimeAccessPolicyResponse,
            Map<String, dynamic>
          >(justInTimeAccessPolicy, (value) => value.toMap()),
      'principalId': principalId,
      'principalIdDisplayName': ?principalIdDisplayName,
      'roleDefinitionId': roleDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      justInTimeAccessPolicy: pulumi.decodeOptionalObjectInput(
        map['justInTimeAccessPolicy'],
        JustInTimeAccessPolicyResponse.fromMap,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalIdDisplayName: pulumi.decodeOptionalInput(
        map['principalIdDisplayName'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
