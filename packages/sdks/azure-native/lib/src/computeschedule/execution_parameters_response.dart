// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retry_policy_response.dart';

/// Extra details needed to run the user's request
class const ExecutionParametersResponse({
  /// Details that could optimize the user's request
  final pulumi.Input<String?>? optimizationPreference,

  /// Retry policy the user can pass
  final pulumi.Input<RetryPolicyResponse?>? retryPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'optimizationPreference': ?optimizationPreference,
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetryPolicyResponse,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      optimizationPreference: pulumi.decodeOptionalInput(
        map['optimizationPreference'],
        pulumi.decodeString,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        RetryPolicyResponse.fromMap,
      ),
    );
  }
}
