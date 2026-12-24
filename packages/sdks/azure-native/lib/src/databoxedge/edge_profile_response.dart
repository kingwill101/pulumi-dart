// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_profile_subscription_response.dart';

/// Details about Edge Profile for the resource
class const EdgeProfileResponse({
  /// Edge Profile Subscription
  final pulumi.Input<EdgeProfileSubscriptionResponse?>? subscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subscription':
          ?pulumi.Input.mapOptionalInputValue<
            EdgeProfileSubscriptionResponse,
            Map<String, dynamic>
          >(subscription, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subscription: pulumi.decodeOptionalObjectInput(
        map['subscription'],
        EdgeProfileSubscriptionResponse.fromMap,
      ),
    );
  }
}
