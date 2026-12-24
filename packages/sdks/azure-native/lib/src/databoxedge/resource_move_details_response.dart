// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Fields for tracking resource move
class const ResourceMoveDetailsResponse({
  /// Denotes whether move operation is in progress
  final pulumi.Input<String?>? operationInProgress,

  /// Denotes the timeout of the operation to finish
  final pulumi.Input<String?>? operationInProgressLockTimeoutInUTC,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationInProgress': ?operationInProgress,
      'operationInProgressLockTimeoutInUTC':
          ?operationInProgressLockTimeoutInUTC,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationInProgress: pulumi.decodeOptionalInput(
        map['operationInProgress'],
        pulumi.decodeString,
      ),
      operationInProgressLockTimeoutInUTC: pulumi.decodeOptionalInput(
        map['operationInProgressLockTimeoutInUTC'],
        pulumi.decodeString,
      ),
    );
  }
}
