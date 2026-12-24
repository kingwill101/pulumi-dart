// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the archive
class const AmlFilesystemArchiveResponseStatus({
  /// Server-defined error code for the archive operation
  required final pulumi.Input<String> errorCode,

  /// Server-defined error message for the archive operation
  required final pulumi.Input<String> errorMessage,

  /// The time of the last completed archive operation
  required final pulumi.Input<String> lastCompletionTime,

  /// The time the latest archive operation started
  required final pulumi.Input<String> lastStartedTime,

  /// The completion percentage of the archive operation
  required final pulumi.Input<int> percentComplete,

  /// The state of the archive operation
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': errorCode,
      'errorMessage': errorMessage,
      'lastCompletionTime': lastCompletionTime,
      'lastStartedTime': lastStartedTime,
      'percentComplete': percentComplete,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeString),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      lastCompletionTime: pulumi.decodeInput(
        map['lastCompletionTime'],
        pulumi.decodeString,
      ),
      lastStartedTime: pulumi.decodeInput(
        map['lastStartedTime'],
        pulumi.decodeString,
      ),
      percentComplete: pulumi.decodeInput(
        map['percentComplete'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
