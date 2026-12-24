// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventTargetRetryPolicy({
  /// The age in seconds to continue to make retry attempts.
  final pulumi.Input<int?>? maximumEventAgeInSeconds,

  /// maximum number of retry attempts to make before the request fails
  final pulumi.Input<int?>? maximumRetryAttempts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumEventAgeInSeconds': ?maximumEventAgeInSeconds,
      'maximumRetryAttempts': ?maximumRetryAttempts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumEventAgeInSeconds: pulumi.decodeOptionalInput(
        map['maximumEventAgeInSeconds'],
        pulumi.decodeInt,
      ),
      maximumRetryAttempts: pulumi.decodeOptionalInput(
        map['maximumRetryAttempts'],
        pulumi.decodeInt,
      ),
    );
  }
}
