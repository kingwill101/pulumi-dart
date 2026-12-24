// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status information about a virtual machine.
class const ComputeVmInstanceViewStatusResponse({
  /// Gets the status Code.
  final pulumi.Input<String?>? code,

  /// Gets the short localizable label for the status.
  final pulumi.Input<String?>? displayStatus,

  /// Gets the message associated with the status.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'displayStatus': ?displayStatus,
      'message': ?message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      displayStatus: pulumi.decodeOptionalInput(
        map['displayStatus'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
