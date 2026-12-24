// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeySetUserStatusResponse({
  /// The user name that will be used for access.
  required final pulumi.Input<String> azureUserName,

  /// The indicator of whether the user is currently deployed for access.
  required final pulumi.Input<String> status,

  /// The additional information describing the current status of this user, if any available.
  required final pulumi.Input<String> statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureUserName': azureUserName,
      'status': status,
      'statusMessage': statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureUserName: pulumi.decodeInput(
        map['azureUserName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
