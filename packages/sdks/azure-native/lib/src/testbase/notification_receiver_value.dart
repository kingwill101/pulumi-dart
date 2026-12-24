// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_group_list_receiver_value.dart';
import 'subscription_receiver_value.dart';
import 'user_object_receiver_value.dart';

/// A notification event receiver value.
class const NotificationReceiverValue({
  /// The user object receiver value.
  final pulumi.Input<DistributionGroupListReceiverValue?>?
  distributionGroupListReceiverValue,

  /// The user object receiver value.
  final pulumi.Input<SubscriptionReceiverValue?>? subscriptionReceiverValue,

  /// The user object receiver value.
  final pulumi.Input<UserObjectReceiverValue?>? userObjectReceiverValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributionGroupListReceiverValue':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionGroupListReceiverValue,
            Map<String, dynamic>
          >(distributionGroupListReceiverValue, (value) => value.toMap()),
      'subscriptionReceiverValue':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionReceiverValue,
            Map<String, dynamic>
          >(subscriptionReceiverValue, (value) => value.toMap()),
      'userObjectReceiverValue':
          ?pulumi.Input.mapOptionalInputValue<
            UserObjectReceiverValue,
            Map<String, dynamic>
          >(userObjectReceiverValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributionGroupListReceiverValue: pulumi.decodeOptionalObjectInput(
        map['distributionGroupListReceiverValue'],
        DistributionGroupListReceiverValue.fromMap,
      ),
      subscriptionReceiverValue: pulumi.decodeOptionalObjectInput(
        map['subscriptionReceiverValue'],
        SubscriptionReceiverValue.fromMap,
      ),
      userObjectReceiverValue: pulumi.decodeOptionalObjectInput(
        map['userObjectReceiverValue'],
        UserObjectReceiverValue.fromMap,
      ),
    );
  }
}
