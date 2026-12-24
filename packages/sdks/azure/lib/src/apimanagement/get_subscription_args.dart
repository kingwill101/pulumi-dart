// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_subscription_get_subscription_args_doc}
/// Arguments for getSubscription.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_subscription_get_subscription_args_doc}
class const GetSubscriptionArgs({
  /// The ID of the API Management Service in which this Subscription exists.
  required final pulumi.Input<String> apiManagementId,

  /// The Identifier for the API Management Subscription.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': apiManagementId,
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeInput(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
