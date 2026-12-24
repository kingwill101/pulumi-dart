// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An associated tenant.
class const AssociatedTenantPropertiesResponse({
  /// The state determines whether users from the associated tenant can be assigned roles for commerce activities like viewing and downloading invoices, managing payments, and making purchases.
  final pulumi.Input<String?>? billingManagementState,

  /// The name of the associated tenant.
  final pulumi.Input<String?>? displayName,

  /// The unique identifier for the billing request that is created when enabling provisioning for an associated tenant.
  required final pulumi.Input<String> provisioningBillingRequestId,

  /// The state determines whether subscriptions and licenses can be provisioned in the associated tenant. It can be set to 'Pending' to initiate a billing request.
  final pulumi.Input<String?>? provisioningManagementState,

  /// The provisioning state of the resource during a long-running operation.
  required final pulumi.Input<String> provisioningState,

  /// The ID that uniquely identifies a tenant.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingManagementState': ?billingManagementState,
      'displayName': ?displayName,
      'provisioningBillingRequestId': provisioningBillingRequestId,
      'provisioningManagementState': ?provisioningManagementState,
      'provisioningState': provisioningState,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingManagementState: pulumi.decodeOptionalInput(
        map['billingManagementState'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      provisioningBillingRequestId: pulumi.decodeInput(
        map['provisioningBillingRequestId'],
        pulumi.decodeString,
      ),
      provisioningManagementState: pulumi.decodeOptionalInput(
        map['provisioningManagementState'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
