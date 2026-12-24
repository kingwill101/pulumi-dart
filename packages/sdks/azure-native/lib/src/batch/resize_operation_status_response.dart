// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resize_error_response.dart';

/// Describes either the current operation (if the pool AllocationState is Resizing) or the previously completed operation (if the AllocationState is Steady).
class const ResizeOperationStatusResponse({
  /// This property is set only if an error occurred during the last pool resize, and only when the pool allocationState is Steady.
  final pulumi.Input<List<ResizeErrorResponse>?>? errors,

  /// The default value is requeue.
  final pulumi.Input<String?>? nodeDeallocationOption,

  /// The default value is 15 minutes. The minimum value is 5 minutes. If you specify a value less than 5 minutes, the Batch service returns an error; if you are calling the REST API directly, the HTTP status code is 400 (Bad Request).
  final pulumi.Input<String?>? resizeTimeout,

  /// The time when this resize operation was started.
  final pulumi.Input<String?>? startTime,

  /// The desired number of dedicated compute nodes in the pool.
  final pulumi.Input<int?>? targetDedicatedNodes,

  /// The desired number of Spot/low-priority compute nodes in the pool.
  final pulumi.Input<int?>? targetLowPriorityNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResizeErrorResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  ResizeErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeDeallocationOption': ?nodeDeallocationOption,
      'resizeTimeout': ?resizeTimeout,
      'startTime': ?startTime,
      'targetDedicatedNodes': ?targetDedicatedNodes,
      'targetLowPriorityNodes': ?targetLowPriorityNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ResizeErrorResponse.fromMap),
      ),
      nodeDeallocationOption: pulumi.decodeOptionalInput(
        map['nodeDeallocationOption'],
        pulumi.decodeString,
      ),
      resizeTimeout: pulumi.decodeOptionalInput(
        map['resizeTimeout'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      targetDedicatedNodes: pulumi.decodeOptionalInput(
        map['targetDedicatedNodes'],
        pulumi.decodeInt,
      ),
      targetLowPriorityNodes: pulumi.decodeOptionalInput(
        map['targetLowPriorityNodes'],
        pulumi.decodeInt,
      ),
    );
  }
}
