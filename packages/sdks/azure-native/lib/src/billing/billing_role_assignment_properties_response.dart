// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the billing role assignment.
class const BillingRoleAssignmentPropertiesResponse({
  /// The name of the billing account.
  required final pulumi.Input<String> billingAccountDisplayName,

  /// The fully qualified ID that uniquely identifies a billing account.
  required final pulumi.Input<String> billingAccountId,

  /// The name of the billing profile.
  required final pulumi.Input<String> billingProfileDisplayName,

  /// The fully qualified ID that uniquely identifies a billing profile.
  required final pulumi.Input<String> billingProfileId,

  /// The ID of the billing request that was created for the role assignment. This is only applicable to cross tenant role assignments or role assignments created through the billing request.
  required final pulumi.Input<String> billingRequestId,

  /// The object ID of the user who created the role assignment.
  required final pulumi.Input<String> createdByPrincipalId,

  /// The principal PUID of the user who created the role assignment.
  required final pulumi.Input<String> createdByPrincipalPuid,

  /// The tenant Id of the user who created the role assignment.
  required final pulumi.Input<String> createdByPrincipalTenantId,

  /// The email address of the user who created the role assignment. This is supported only for billing accounts with agreement type Enterprise Agreement.
  required final pulumi.Input<String> createdByUserEmailAddress,

  /// The date the role assignment was created.
  required final pulumi.Input<String> createdOn,

  /// The name of the customer.
  required final pulumi.Input<String> customerDisplayName,

  /// The fully qualified ID that uniquely identifies a customer.
  required final pulumi.Input<String> customerId,

  /// The name of the invoice section.
  required final pulumi.Input<String> invoiceSectionDisplayName,

  /// The fully qualified ID that uniquely identifies an invoice section.
  required final pulumi.Input<String> invoiceSectionId,

  /// The principal PUID of the user who modified the role assignment.
  required final pulumi.Input<String> modifiedByPrincipalId,

  /// The principal PUID of the user who modified the role assignment.
  required final pulumi.Input<String> modifiedByPrincipalPuid,

  /// The tenant Id of the user who modified the role assignment.
  required final pulumi.Input<String> modifiedByPrincipalTenantId,

  /// The email address of the user who modified the role assignment. This is supported only for billing accounts with agreement type Enterprise Agreement.
  required final pulumi.Input<String> modifiedByUserEmailAddress,

  /// The date the role assignment was modified.
  required final pulumi.Input<String> modifiedOn,

  /// The display name of the principal to whom the role was assigned.
  required final pulumi.Input<String> principalDisplayName,

  /// The object id of the user to whom the role was assigned.
  final pulumi.Input<String?>? principalId,

  /// The principal PUID of the user to whom the role was assigned.
  final pulumi.Input<String?>? principalPuid,

  /// The principal tenant id of the user to whom the role was assigned.
  final pulumi.Input<String?>? principalTenantId,

  /// The friendly name of the tenant of the user to whom the role was assigned. This will be 'Primary Tenant' for the primary tenant of the billing account.
  required final pulumi.Input<String> principalTenantName,

  /// The type of a role Assignment.
  required final pulumi.Input<String> principalType,

  /// The provisioning state of the resource during a long-running operation.
  required final pulumi.Input<String> provisioningState,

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
      'billingAccountDisplayName': billingAccountDisplayName,
      'billingAccountId': billingAccountId,
      'billingProfileDisplayName': billingProfileDisplayName,
      'billingProfileId': billingProfileId,
      'billingRequestId': billingRequestId,
      'createdByPrincipalId': createdByPrincipalId,
      'createdByPrincipalPuid': createdByPrincipalPuid,
      'createdByPrincipalTenantId': createdByPrincipalTenantId,
      'createdByUserEmailAddress': createdByUserEmailAddress,
      'createdOn': createdOn,
      'customerDisplayName': customerDisplayName,
      'customerId': customerId,
      'invoiceSectionDisplayName': invoiceSectionDisplayName,
      'invoiceSectionId': invoiceSectionId,
      'modifiedByPrincipalId': modifiedByPrincipalId,
      'modifiedByPrincipalPuid': modifiedByPrincipalPuid,
      'modifiedByPrincipalTenantId': modifiedByPrincipalTenantId,
      'modifiedByUserEmailAddress': modifiedByUserEmailAddress,
      'modifiedOn': modifiedOn,
      'principalDisplayName': principalDisplayName,
      'principalId': ?principalId,
      'principalPuid': ?principalPuid,
      'principalTenantId': ?principalTenantId,
      'principalTenantName': principalTenantName,
      'principalType': principalType,
      'provisioningState': provisioningState,
      'roleDefinitionId': roleDefinitionId,
      'scope': ?scope,
      'userAuthenticationType': ?userAuthenticationType,
      'userEmailAddress': ?userEmailAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountDisplayName: pulumi.decodeInput(
        map['billingAccountDisplayName'],
        pulumi.decodeString,
      ),
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      billingProfileDisplayName: pulumi.decodeInput(
        map['billingProfileDisplayName'],
        pulumi.decodeString,
      ),
      billingProfileId: pulumi.decodeInput(
        map['billingProfileId'],
        pulumi.decodeString,
      ),
      billingRequestId: pulumi.decodeInput(
        map['billingRequestId'],
        pulumi.decodeString,
      ),
      createdByPrincipalId: pulumi.decodeInput(
        map['createdByPrincipalId'],
        pulumi.decodeString,
      ),
      createdByPrincipalPuid: pulumi.decodeInput(
        map['createdByPrincipalPuid'],
        pulumi.decodeString,
      ),
      createdByPrincipalTenantId: pulumi.decodeInput(
        map['createdByPrincipalTenantId'],
        pulumi.decodeString,
      ),
      createdByUserEmailAddress: pulumi.decodeInput(
        map['createdByUserEmailAddress'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      customerDisplayName: pulumi.decodeInput(
        map['customerDisplayName'],
        pulumi.decodeString,
      ),
      customerId: pulumi.decodeInput(map['customerId'], pulumi.decodeString),
      invoiceSectionDisplayName: pulumi.decodeInput(
        map['invoiceSectionDisplayName'],
        pulumi.decodeString,
      ),
      invoiceSectionId: pulumi.decodeInput(
        map['invoiceSectionId'],
        pulumi.decodeString,
      ),
      modifiedByPrincipalId: pulumi.decodeInput(
        map['modifiedByPrincipalId'],
        pulumi.decodeString,
      ),
      modifiedByPrincipalPuid: pulumi.decodeInput(
        map['modifiedByPrincipalPuid'],
        pulumi.decodeString,
      ),
      modifiedByPrincipalTenantId: pulumi.decodeInput(
        map['modifiedByPrincipalTenantId'],
        pulumi.decodeString,
      ),
      modifiedByUserEmailAddress: pulumi.decodeInput(
        map['modifiedByUserEmailAddress'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      principalDisplayName: pulumi.decodeInput(
        map['principalDisplayName'],
        pulumi.decodeString,
      ),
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
      principalTenantName: pulumi.decodeInput(
        map['principalTenantName'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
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
