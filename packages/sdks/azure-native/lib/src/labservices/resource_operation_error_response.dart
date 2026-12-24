// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Error details of the latest operation failure on this resource
class const ResourceOperationErrorResponse({
  /// The operation action that failed
  final pulumi.Input<String?>? action,

  /// The code that corresponds to the type of operation failure
  final pulumi.Input<String?>? code,

  /// The operation failure message
  final pulumi.Input<String?>? message,

  /// The datetime of when the error occured
  final pulumi.Input<String?>? timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'code': ?code,
      'message': ?message,
      'timestamp': ?timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      timestamp: pulumi.decodeOptionalInput(
        map['timestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
