// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retry_policy.dart';

/// Extra details needed to run the user's request
class const ExecutionParameters({
  /// Details that could optimize the user's request
  final pulumi.Input<dynamic>? optimizationPreference,

  /// Retry policy the user can pass
  final pulumi.Input<RetryPolicy?>? retryPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'optimizationPreference': ?optimizationPreference,
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      optimizationPreference: pulumi.decodeOptionalInput(
        map['optimizationPreference'],
        (value) => value,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        RetryPolicy.fromMap,
      ),
    );
  }
}
