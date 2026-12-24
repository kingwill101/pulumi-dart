// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of managed integration runtime operation result.
class const ManagedIntegrationRuntimeOperationResultResponse({
  /// The activity id for the operation request.
  required final pulumi.Input<String> activityId,

  /// The error code.
  required final pulumi.Input<String> errorCode,

  /// Managed integration runtime error parameters.
  required final pulumi.Input<List<String>> parameters,

  /// The operation result.
  required final pulumi.Input<String> result,

  /// The start time of the operation.
  required final pulumi.Input<String> startTime,

  /// The operation type. Could be start or stop.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activityId': activityId,
      'errorCode': errorCode,
      'parameters': parameters,
      'result': result,
      'startTime': startTime,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activityId: pulumi.decodeInput(map['activityId'], pulumi.decodeString),
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeString),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      result: pulumi.decodeInput(map['result'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
