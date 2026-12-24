// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceMoveDetails will be returned in response to GetResource call from ARM
class const ResourceMoveDetailsResponse({
  /// Completion time in UTC of latest ResourceMove operation attempted. ISO 8601 format.
  final pulumi.Input<String?>? completionTimeUtc,

  /// CorrelationId of latest ResourceMove operation attempted
  final pulumi.Input<String?>? operationId,

  /// ARM resource path of source resource
  final pulumi.Input<String?>? sourceResourcePath,

  /// Start time in UTC of latest ResourceMove operation attempted. ISO 8601 format.
  final pulumi.Input<String?>? startTimeUtc,

  /// ARM resource path of target resource used in latest ResourceMove operation
  final pulumi.Input<String?>? targetResourcePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionTimeUtc': ?completionTimeUtc,
      'operationId': ?operationId,
      'sourceResourcePath': ?sourceResourcePath,
      'startTimeUtc': ?startTimeUtc,
      'targetResourcePath': ?targetResourcePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionTimeUtc: pulumi.decodeOptionalInput(
        map['completionTimeUtc'],
        pulumi.decodeString,
      ),
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      sourceResourcePath: pulumi.decodeOptionalInput(
        map['sourceResourcePath'],
        pulumi.decodeString,
      ),
      startTimeUtc: pulumi.decodeOptionalInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      targetResourcePath: pulumi.decodeOptionalInput(
        map['targetResourcePath'],
        pulumi.decodeString,
      ),
    );
  }
}
