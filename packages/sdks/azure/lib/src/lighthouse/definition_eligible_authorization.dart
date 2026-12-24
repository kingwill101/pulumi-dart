// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'definition_eligible_authorization_just_in_time_access_policy.dart';

class const DefinitionEligibleAuthorization({
  /// A `justInTimeAccessPolicy` block as defined below.
  final pulumi.Input<DefinitionEligibleAuthorizationJustInTimeAccessPolicy?>?
  justInTimeAccessPolicy,

  /// The display name of the Azure Active Directory Principal.
  final pulumi.Input<String?>? principalDisplayName,

  /// Principal ID of the security group/service principal/user that would be assigned permissions to the projected subscription.
  required final pulumi.Input<String> principalId,

  /// The Principal ID of the Azure built-in role that defines the permissions that the Azure Active Directory will have on the projected scope.
  required final pulumi.Input<String> roleDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'justInTimeAccessPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DefinitionEligibleAuthorizationJustInTimeAccessPolicy,
            Map<String, dynamic>
          >(justInTimeAccessPolicy, (value) => value.toMap()),
      'principalDisplayName': ?principalDisplayName,
      'principalId': principalId,
      'roleDefinitionId': roleDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      justInTimeAccessPolicy: pulumi.decodeOptionalObjectInput(
        map['justInTimeAccessPolicy'],
        DefinitionEligibleAuthorizationJustInTimeAccessPolicy.fromMap,
      ),
      principalDisplayName: pulumi.decodeOptionalInput(
        map['principalDisplayName'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
