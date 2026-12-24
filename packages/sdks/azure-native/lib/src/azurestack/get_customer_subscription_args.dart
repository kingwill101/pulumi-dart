// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestack_get_customer_subscription_args_doc}
/// Arguments for getCustomerSubscription.
/// {@endtemplate}
/// {@macro pulumi_azurestack_get_customer_subscription_args_doc}
class const GetCustomerSubscriptionArgs({
  /// Name of the product.
  required final pulumi.Input<String> customerSubscriptionName,

  /// Name of the Azure Stack registration.
  required final pulumi.Input<String> registrationName,

  /// Name of the resource group.
  required final pulumi.Input<String> resourceGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerSubscriptionName': customerSubscriptionName,
      'registrationName': registrationName,
      'resourceGroup': resourceGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerSubscriptionName: pulumi.decodeInput(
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
    );
  }
}
