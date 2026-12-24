// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties corresponding to a line channel registration
class const LineRegistrationResponse({
  /// Access token for the line channel registration
  final pulumi.Input<String?>? channelAccessToken,

  /// Secret for the line channel registration
  final pulumi.Input<String?>? channelSecret,

  /// Id generated for the line channel registration
  required final pulumi.Input<String> generatedId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelAccessToken': ?channelAccessToken,
      'channelSecret': ?channelSecret,
      'generatedId': generatedId,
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
      generatedId: pulumi.decodeInput(map['generatedId'], pulumi.decodeString),
    );
  }
}
