// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details of the latest move operation performed on the Azure Resource
class const VaultPropertiesResponseMoveDetails({
  /// End Time of the Resource Move Operation
  required final pulumi.Input<String> completionTimeUtc,

  /// OperationId of the Resource Move Operation
  required final pulumi.Input<String> operationId,

  /// Source Resource of the Resource Move Operation
  required final pulumi.Input<String> sourceResourceId,

  /// Start Time of the Resource Move Operation
  required final pulumi.Input<String> startTimeUtc,

  /// Target Resource of the Resource Move Operation
  required final pulumi.Input<String> targetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionTimeUtc': completionTimeUtc,
      'operationId': operationId,
      'sourceResourceId': sourceResourceId,
      'startTimeUtc': startTimeUtc,
      'targetResourceId': targetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionTimeUtc: pulumi.decodeInput(
        map['completionTimeUtc'],
        pulumi.decodeString,
      ),
      operationId: pulumi.decodeInput(map['operationId'], pulumi.decodeString),
      sourceResourceId: pulumi.decodeInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      startTimeUtc: pulumi.decodeInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
