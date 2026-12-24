// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties corresponding to a line channel registration
class const LineRegistration({
  /// Access token for the line channel registration
  final pulumi.Input<String?>? channelAccessToken,

  /// Secret for the line channel registration
  final pulumi.Input<String?>? channelSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelAccessToken': ?channelAccessToken,
      'channelSecret': ?channelSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelAccessToken: pulumi.decodeOptionalInput(
        map['channelAccessToken'],
        pulumi.decodeString,
      ),
      channelSecret: pulumi.decodeOptionalInput(
        map['channelSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
