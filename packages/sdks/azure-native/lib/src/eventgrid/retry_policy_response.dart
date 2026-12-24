// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the retry policy for an event subscription.
class RetryPolicyResponse {
  /// Time To Live (in minutes) for events.
  final pulumi.Input<int?>? eventTimeToLiveInMinutes;

  /// Maximum number of delivery retry attempts for events.
  final pulumi.Input<int?>? maxDeliveryAttempts;

  /// Creates a new [RetryPolicyResponse].
  /// [eventTimeToLiveInMinutes] Time To Live (in minutes) for events.
  /// [maxDeliveryAttempts] Maximum number of delivery retry attempts for events.
  new({
    pulumi.Input<int?>? eventTimeToLiveInMinutes,
    pulumi.Input<int?>? maxDeliveryAttempts,
  }) : eventTimeToLiveInMinutes =
           eventTimeToLiveInMinutes ?? pulumi.Input.fromValue(1440),
       maxDeliveryAttempts = maxDeliveryAttempts ?? pulumi.Input.fromValue(30);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventTimeToLiveInMinutes': ?eventTimeToLiveInMinutes,
      'maxDeliveryAttempts': ?maxDeliveryAttempts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventTimeToLiveInMinutes: pulumi.decodeOptionalInput(
        map['eventTimeToLiveInMinutes'],
        pulumi.decodeInt,
      ),
      maxDeliveryAttempts: pulumi.decodeOptionalInput(
        map['maxDeliveryAttempts'],
        pulumi.decodeInt,
      ),
    );
  }
}
