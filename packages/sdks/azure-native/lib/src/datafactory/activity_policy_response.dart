// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Execution policy for an activity.
class const ActivityPolicyResponse({
  /// Maximum ordinary retry attempts. Default is 0. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? retry,

  /// Interval between each retry attempt (in seconds). The default is 30 sec.
  final pulumi.Input<int?>? retryIntervalInSeconds,

  /// When set to true, Input from activity is considered as secure and will not be logged to monitoring.
  final pulumi.Input<bool?>? secureInput,

  /// When set to true, Output from activity is considered as secure and will not be logged to monitoring.
  final pulumi.Input<bool?>? secureOutput,

  /// Specifies the timeout for the activity to run. The default timeout is 7 days. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retry': ?retry,
      'retryIntervalInSeconds': ?retryIntervalInSeconds,
      'secureInput': ?secureInput,
      'secureOutput': ?secureOutput,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retry: pulumi.decodeOptionalInput(map['retry'], (value) => value),
      retryIntervalInSeconds: pulumi.decodeOptionalInput(
        map['retryIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      secureInput: pulumi.decodeOptionalInput(
        map['secureInput'],
        pulumi.decodeBool,
      ),
      secureOutput: pulumi.decodeOptionalInput(
        map['secureOutput'],
        pulumi.decodeBool,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], (value) => value),
    );
  }
}
