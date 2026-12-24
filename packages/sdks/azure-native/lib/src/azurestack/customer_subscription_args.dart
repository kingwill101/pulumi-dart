// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestack_customer_subscription_args_doc}
/// The set of arguments for CustomerSubscription.
/// {@endtemplate}
/// {@macro pulumi_azurestack_customer_subscription_args_doc}
class const CustomerSubscriptionArgs({
  /// Name of the product.
  final pulumi.Input<String?>? customerSubscriptionName,

  /// Name of the Azure Stack registration.
  required final pulumi.Input<String> registrationName,

  /// Name of the resource group.
  required final pulumi.Input<String> resourceGroup,

  /// Tenant Id.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerSubscriptionName': ?customerSubscriptionName,
      'registrationName': registrationName,
      'resourceGroup': resourceGroup,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerSubscriptionName: pulumi.decodeOptionalInput(
        map['customerSubscriptionName'],
        pulumi.decodeString,
      ),
      registrationName: pulumi.decodeInput(
        map['registrationName'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
