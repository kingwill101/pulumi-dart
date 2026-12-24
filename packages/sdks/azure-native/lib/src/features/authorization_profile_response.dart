// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authorization Profile
class const AuthorizationProfileResponse({
  /// The approved time
  required final pulumi.Input<String> approvedTime,

  /// The approver
  required final pulumi.Input<String> approver,

  /// The requested time
  required final pulumi.Input<String> requestedTime,

  /// The requester
  required final pulumi.Input<String> requester,

  /// The requester object id
  required final pulumi.Input<String> requesterObjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvedTime': approvedTime,
      'approver': approver,
      'requestedTime': requestedTime,
      'requester': requester,
      'requesterObjectId': requesterObjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvedTime: pulumi.decodeInput(
        map['approvedTime'],
        pulumi.decodeString,
      ),
      approver: pulumi.decodeInput(map['approver'], pulumi.decodeString),
      requestedTime: pulumi.decodeInput(
        map['requestedTime'],
        pulumi.decodeString,
      ),
      requester: pulumi.decodeInput(map['requester'], pulumi.decodeString),
      requesterObjectId: pulumi.decodeInput(
        map['requesterObjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
