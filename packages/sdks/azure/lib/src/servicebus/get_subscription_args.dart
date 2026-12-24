// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_get_subscription_get_subscription_args_doc}
/// Arguments for getSubscription.
/// {@endtemplate}
/// {@macro pulumi_servicebus_get_subscription_get_subscription_args_doc}
class const GetSubscriptionArgs({
  /// Specifies the name of the ServiceBus Subscription.
  required final pulumi.Input<String> name,
  final pulumi.Input<String?>? namespaceName,
  final pulumi.Input<String?>? resourceGroupName,

  /// The ID of the ServiceBus Topic where the Service Bus Subscription exists.
  final pulumi.Input<String?>? topicId,
  final pulumi.Input<String?>? topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'namespaceName': ?namespaceName,
      'resourceGroupName': ?resourceGroupName,
      'topicId': ?topicId,
      'topicName': ?topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      topicId: pulumi.decodeOptionalInput(map['topicId'], pulumi.decodeString),
      topicName: pulumi.decodeOptionalInput(
        map['topicName'],
        pulumi.decodeString,
      ),
    );
  }
}
