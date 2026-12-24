// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retry.dart';
import 'rollback.dart';

/// Configuration of the repair action.
class const RepairMode({
  /// Optional. Retries a failed job.
  final pulumi.Input<Retry?>? retry,

  /// Optional. Rolls back a `Rollout`.
  final pulumi.Input<Rollback?>? rollback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retry': ?pulumi.Input.mapOptionalInputValue<Retry, Map<String, dynamic>>(
        retry,
        (value) => value.toMap(),
      ),
      'rollback':
          ?pulumi.Input.mapOptionalInputValue<Rollback, Map<String, dynamic>>(
            rollback,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retry: pulumi.decodeOptionalObjectInput(map['retry'], Retry.fromMap),
      rollback: pulumi.decodeOptionalObjectInput(
        map['rollback'],
        Rollback.fromMap,
      ),
    );
  }
}
