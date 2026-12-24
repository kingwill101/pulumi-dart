// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the billing role assignment.
class const BillingRoleAssignmentProperties({
  /// The object id of the user to whom the role was assigned.
  final pulumi.Input<String?>? principalId,

  /// The principal PUID of the user to whom the role was assigned.
  final pulumi.Input<String?>? principalPuid,

  /// The principal tenant id of the user to whom the role was assigned.
  final pulumi.Input<String?>? principalTenantId,

  /// The ID of the role definition.
  required final pulumi.Input<String> roleDefinitionId,

  /// The scope at which the role was assigned.
  final pulumi.Input<String?>? scope,

  /// The authentication type of the user, whether Organization or MSA, of the user to whom the role was assigned. This is supported only for billing accounts with agreement type Enterprise Agreement.
  final pulumi.Input<String?>? userAuthenticationType,

  /// The email address of the user to whom the role was assigned. This is supported only for billing accounts with agreement type Enterprise Agreement.
  final pulumi.Input<String?>? userEmailAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': ?principalId,
      'principalPuid': ?principalPuid,
      'principalTenantId': ?principalTenantId,
      'roleDefinitionId': roleDefinitionId,
      'scope': ?scope,
      'userAuthenticationType': ?userAuthenticationType,
      'userEmailAddress': ?userEmailAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      principalPuid: pulumi.decodeOptionalInput(
        map['principalPuid'],
        pulumi.decodeString,
      ),
      principalTenantId: pulumi.decodeOptionalInput(
        map['principalTenantId'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      userAuthenticationType: pulumi.decodeOptionalInput(
        map['userAuthenticationType'],
        pulumi.decodeString,
      ),
      userEmailAddress: pulumi.decodeOptionalInput(
        map['userEmailAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
