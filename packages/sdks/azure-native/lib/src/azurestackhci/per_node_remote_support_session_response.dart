// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Remote Support Node Session Details on the Node.
class const PerNodeRemoteSupportSessionResponse({
  /// Remote Support Access Level
  required final pulumi.Input<String> accessLevel,

  /// Duration of Remote Support Enablement
  required final pulumi.Input<double> duration,

  /// Name of the node
  required final pulumi.Input<String> nodeName,

  /// Remote Support Session EndTime on the Node
  required final pulumi.Input<String> sessionEndTime,

  /// Remote Support Session StartTime on the Node
  required final pulumi.Input<String> sessionStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLevel': accessLevel,
      'duration': duration,
      'nodeName': nodeName,
      'sessionEndTime': sessionEndTime,
      'sessionStartTime': sessionStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevel: pulumi.decodeInput(map['accessLevel'], pulumi.decodeString),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeNumber),
      nodeName: pulumi.decodeInput(map['nodeName'], pulumi.decodeString),
      sessionEndTime: pulumi.decodeInput(
        map['sessionEndTime'],
        pulumi.decodeString,
      ),
      sessionStartTime: pulumi.decodeInput(
        map['sessionStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
