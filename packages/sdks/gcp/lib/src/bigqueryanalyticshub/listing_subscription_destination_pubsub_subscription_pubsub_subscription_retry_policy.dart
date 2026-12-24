// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionRetryPolicy({
  /// The maximum delay between consecutive deliveries of a given message.
  /// Value should be between 0 and 600 seconds. Defaults to 600 seconds.
  final pulumi.Input<String?>? maximumBackoff,

  /// The minimum delay between consecutive deliveries of a given message.
  /// Value should be between 0 and 600 seconds. Defaults to 10 seconds.
  final pulumi.Input<String?>? minimumBackoff,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumBackoff': ?maximumBackoff,
      'minimumBackoff': ?minimumBackoff,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumBackoff: pulumi.decodeOptionalInput(
        map['maximumBackoff'],
        pulumi.decodeString,
      ),
      minimumBackoff: pulumi.decodeOptionalInput(
        map['minimumBackoff'],
        pulumi.decodeString,
      ),
    );
  }
}
