// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of any error encountered on last collection attempt
class const ConnectorCollectionErrorInfoConnectorResponse({
  /// Short error message
  required final pulumi.Input<String> errorCode,

  /// Detailed error message
  required final pulumi.Input<String> errorMessage,

  /// Time the error started occurring (Last time error occurred in lastRun)
  required final pulumi.Input<String> errorStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': errorCode,
      'errorMessage': errorMessage,
      'errorStartTime': errorStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeString),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      errorStartTime: pulumi.decodeInput(
        map['errorStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
