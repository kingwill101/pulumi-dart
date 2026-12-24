// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pubsub_v1beta1a_get_subscription_pubsub_v1beta1a_args_doc}
/// Arguments for getSubscription.
/// {@endtemplate}
/// {@macro pulumi_pubsub_v1beta1a_get_subscription_pubsub_v1beta1a_args_doc}
class const GetSubscriptionPubsubV1beta1aArgs({
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subscriptionId': subscriptionId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
