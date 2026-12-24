// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineRetryPolicy({
  /// The maximum number of delivery attempts for any message. The value must
  /// be between 1 and 100.
  /// The default value for this field is 5.
  final pulumi.Input<int?>? maxAttempts,

  /// The maximum amount of seconds to wait between retry attempts. The value
  /// must be between 1 and 600.
  /// The default value for this field is 60.
  final pulumi.Input<String?>? maxRetryDelay,

  /// The minimum amount of seconds to wait between retry attempts. The value
  /// must be between 1 and 600.
  /// The default value for this field is 5.
  final pulumi.Input<String?>? minRetryDelay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxAttempts': ?maxAttempts,
      'maxRetryDelay': ?maxRetryDelay,
      'minRetryDelay': ?minRetryDelay,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxAttempts: pulumi.decodeOptionalInput(
        map['maxAttempts'],
        pulumi.decodeInt,
      ),
      maxRetryDelay: pulumi.decodeOptionalInput(
        map['maxRetryDelay'],
        pulumi.decodeString,
      ),
      minRetryDelay: pulumi.decodeOptionalInput(
        map['minRetryDelay'],
        pulumi.decodeString,
      ),
    );
  }
}
