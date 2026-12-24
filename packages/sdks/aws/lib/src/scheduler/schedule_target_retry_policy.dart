// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleTargetRetryPolicy({
  /// Maximum amount of time, in seconds, to continue to make retry attempts. Ranges from `60` to `86400` (default).
  final pulumi.Input<int?>? maximumEventAgeInSeconds,

  /// Maximum number of retry attempts to make before the request fails. Ranges from `0` to `185` (default).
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
