// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The last operation on ComputeInstance.
class const ComputeInstanceLastOperationResponse({
  /// Name of the last operation.
  final pulumi.Input<String?>? operationName,

  /// Operation status.
  final pulumi.Input<String?>? operationStatus,

  /// Time of the last operation.
  final pulumi.Input<String?>? operationTime,

  /// Trigger of operation.
  final pulumi.Input<String?>? operationTrigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationName': ?operationName,
      'operationStatus': ?operationStatus,
      'operationTime': ?operationTime,
      'operationTrigger': ?operationTrigger,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationName: pulumi.decodeOptionalInput(
        map['operationName'],
        pulumi.decodeString,
      ),
      operationStatus: pulumi.decodeOptionalInput(
        map['operationStatus'],
        pulumi.decodeString,
      ),
      operationTime: pulumi.decodeOptionalInput(
        map['operationTime'],
        pulumi.decodeString,
      ),
      operationTrigger: pulumi.decodeOptionalInput(
        map['operationTrigger'],
        pulumi.decodeString,
      ),
    );
  }
}
