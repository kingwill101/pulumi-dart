// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A policy that specifies how Pub/Sub retries message delivery. Retry delay will be exponential based on provided minimum and maximum backoffs. https://en.wikipedia.org/wiki/Exponential_backoff. RetryPolicy will be triggered on NACKs or acknowledgement deadline exceeded events for a given message. Retry Policy is implemented on a best effort basis. At times, the delay between consecutive deliveries may not match the configuration. That is, delay can be more or less than configured backoff.
class const RetryPolicyResponse({
  /// Optional. The maximum delay between consecutive deliveries of a given message. Value should be between 0 and 600 seconds. Defaults to 600 seconds.
  required final pulumi.Input<String> maximumBackoff,

  /// Optional. The minimum delay between consecutive deliveries of a given message. Value should be between 0 and 600 seconds. Defaults to 10 seconds.
  required final pulumi.Input<String> minimumBackoff,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumBackoff': maximumBackoff,
      'minimumBackoff': minimumBackoff,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumBackoff: pulumi.decodeInput(
        map['maximumBackoff'],
        pulumi.decodeString,
      ),
      minimumBackoff: pulumi.decodeInput(
        map['minimumBackoff'],
        pulumi.decodeString,
      ),
    );
  }
}
