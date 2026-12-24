// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retry_type.dart';

class const RetryPolicy({
  /// Gets or sets the number of times a retry should be attempted.
  final pulumi.Input<int?>? retryCount,

  /// Gets or sets the retry interval between retries, specify duration in ISO 8601 format.
  final pulumi.Input<String?>? retryInterval,

  /// Gets or sets the retry strategy to be used.
  final pulumi.Input<RetryType?>? retryType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retryCount': ?retryCount,
      'retryInterval': ?retryInterval,
      'retryType': ?pulumi.Input.mapOptionalInputValue<RetryType, String>(
        retryType,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retryCount: pulumi.decodeOptionalInput(
        map['retryCount'],
        pulumi.decodeInt,
      ),
      retryInterval: pulumi.decodeOptionalInput(
        map['retryInterval'],
        pulumi.decodeString,
      ),
      retryType: pulumi.decodeEnumOptionalInput(
        map['retryType'],
        RetryType.fromValue,
      ),
    );
  }
}
