// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SessionInfoResponse({
  /// // [Preview] Id of the session.
  required final pulumi.Input<String> sessionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sessionId': sessionId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sessionId: pulumi.decodeInput(map['sessionId'], pulumi.decodeString),
    );
  }
}
