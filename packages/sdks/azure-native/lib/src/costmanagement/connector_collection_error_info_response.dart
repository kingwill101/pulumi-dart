// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of any error encountered on last collection attempt
class const ConnectorCollectionErrorInfoResponse({
  /// Short error code
  required final pulumi.Input<String> errorCode,

  /// External Provider error message
  required final pulumi.Input<String> errorInnerMessage,

  /// Detailed error message
  required final pulumi.Input<String> errorMessage,

  /// Time the error started occurring (Last time error occurred in lastChecked)
  required final pulumi.Input<String> errorStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': errorCode,
      'errorInnerMessage': errorInnerMessage,
      'errorMessage': errorMessage,
      'errorStartTime': errorStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeString),
      errorInnerMessage: pulumi.decodeInput(
        map['errorInnerMessage'],
        pulumi.decodeString,
      ),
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
