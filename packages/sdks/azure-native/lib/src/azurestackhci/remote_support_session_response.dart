// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a remote support session.
class const RemoteSupportSessionResponse({
  /// The level of access granted during the remote support session.
  required final pulumi.Input<String> accessLevel,

  /// The end time of the remote support session, in UTC.
  required final pulumi.Input<String> sessionEndTime,

  /// Unique session Id.
  required final pulumi.Input<String> sessionId,

  /// The start time of the remote support session, in UTC.
  required final pulumi.Input<String> sessionStartTime,

  /// The location where the session transcript is stored.
  required final pulumi.Input<String> transcriptLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLevel': accessLevel,
      'sessionEndTime': sessionEndTime,
      'sessionId': sessionId,
      'sessionStartTime': sessionStartTime,
      'transcriptLocation': transcriptLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevel: pulumi.decodeInput(map['accessLevel'], pulumi.decodeString),
      sessionEndTime: pulumi.decodeInput(
        map['sessionEndTime'],
        pulumi.decodeString,
      ),
      sessionId: pulumi.decodeInput(map['sessionId'], pulumi.decodeString),
      sessionStartTime: pulumi.decodeInput(
        map['sessionStartTime'],
        pulumi.decodeString,
      ),
      transcriptLocation: pulumi.decodeInput(
        map['transcriptLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
