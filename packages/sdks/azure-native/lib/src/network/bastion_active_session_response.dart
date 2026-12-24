// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The session detail for a target.
class const BastionActiveSessionResponse({
  /// The protocol used to connect to the target.
  required final pulumi.Input<String> protocol,

  /// The type of the resource.
  required final pulumi.Input<String> resourceType,

  /// Duration in mins the session has been active.
  required final pulumi.Input<double> sessionDurationInMins,

  /// A unique id for the session.
  required final pulumi.Input<String> sessionId,

  /// The time when the session started.
  required final pulumi.Input<dynamic> startTime,

  /// The host name of the target.
  required final pulumi.Input<String> targetHostName,

  /// The IP Address of the target.
  required final pulumi.Input<String> targetIpAddress,

  /// The resource group of the target.
  required final pulumi.Input<String> targetResourceGroup,

  /// The resource id of the target.
  required final pulumi.Input<String> targetResourceId,

  /// The subscription id for the target virtual machine.
  required final pulumi.Input<String> targetSubscriptionId,

  /// The user name who is active on this session.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protocol': protocol,
      'resourceType': resourceType,
      'sessionDurationInMins': sessionDurationInMins,
      'sessionId': sessionId,
      'startTime': startTime,
      'targetHostName': targetHostName,
      'targetIpAddress': targetIpAddress,
      'targetResourceGroup': targetResourceGroup,
      'targetResourceId': targetResourceId,
      'targetSubscriptionId': targetSubscriptionId,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      sessionDurationInMins: pulumi.decodeInput(
        map['sessionDurationInMins'],
        pulumi.decodeNumber,
      ),
      sessionId: pulumi.decodeInput(map['sessionId'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], (value) => value),
      targetHostName: pulumi.decodeInput(
        map['targetHostName'],
        pulumi.decodeString,
      ),
      targetIpAddress: pulumi.decodeInput(
        map['targetIpAddress'],
        pulumi.decodeString,
      ),
      targetResourceGroup: pulumi.decodeInput(
        map['targetResourceGroup'],
        pulumi.decodeString,
      ),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      targetSubscriptionId: pulumi.decodeInput(
        map['targetSubscriptionId'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
