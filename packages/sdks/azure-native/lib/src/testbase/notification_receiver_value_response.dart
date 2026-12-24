// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_group_list_receiver_value_response.dart';
import 'subscription_receiver_value_response.dart';
import 'user_object_receiver_value_response.dart';

/// A notification event receiver value.
class const NotificationReceiverValueResponse({
  /// The user object receiver value.
  final pulumi.Input<DistributionGroupListReceiverValueResponse?>?
  distributionGroupListReceiverValue,

  /// The user object receiver value.
  final pulumi.Input<SubscriptionReceiverValueResponse?>?
  subscriptionReceiverValue,

  /// The user object receiver value.
  final pulumi.Input<UserObjectReceiverValueResponse?>? userObjectReceiverValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributionGroupListReceiverValue':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionGroupListReceiverValueResponse,
            Map<String, dynamic>
          >(distributionGroupListReceiverValue, (value) => value.toMap()),
      'subscriptionReceiverValue':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionReceiverValueResponse,
            Map<String, dynamic>
          >(subscriptionReceiverValue, (value) => value.toMap()),
      'userObjectReceiverValue':
          ?pulumi.Input.mapOptionalInputValue<
            UserObjectReceiverValueResponse,
            Map<String, dynamic>
          >(userObjectReceiverValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributionGroupListReceiverValue: pulumi.decodeOptionalObjectInput(
        map['distributionGroupListReceiverValue'],
        DistributionGroupListReceiverValueResponse.fromMap,
      ),
      subscriptionReceiverValue: pulumi.decodeOptionalObjectInput(
        map['subscriptionReceiverValue'],
        SubscriptionReceiverValueResponse.fromMap,
      ),
      userObjectReceiverValue: pulumi.decodeOptionalObjectInput(
        map['userObjectReceiverValue'],
        UserObjectReceiverValueResponse.fromMap,
      ),
    );
  }
}
