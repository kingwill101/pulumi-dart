// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retry_response.dart';
import 'rollback_response.dart';

/// Configuration of the repair action.
class const RepairModeResponse({
  /// Optional. Retries a failed job.
  required final pulumi.Input<RetryResponse> retry,

  /// Optional. Rolls back a `Rollout`.
  required final pulumi.Input<RollbackResponse> rollback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retry': pulumi.Input.mapInputValue<RetryResponse, Map<String, dynamic>>(
        retry,
        (value) => value.toMap(),
      ),
      'rollback':
          pulumi.Input.mapInputValue<RollbackResponse, Map<String, dynamic>>(
            rollback,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retry: pulumi.decodeObjectInput(map['retry'], RetryResponse.fromMap),
      rollback: pulumi.decodeObjectInput(
        map['rollback'],
        RollbackResponse.fromMap,
      ),
    );
  }
}
