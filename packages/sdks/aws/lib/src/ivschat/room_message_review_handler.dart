// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RoomMessageReviewHandler({
  /// The fallback behavior (whether the message
  /// is allowed or denied) if the handler does not return a valid response,
  /// encounters an error, or times out. Valid values: `ALLOW`, `DENY`.
  final pulumi.Input<String?>? fallbackResult,

  /// ARN of the lambda message review handler function.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fallbackResult': ?fallbackResult, 'uri': ?uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fallbackResult: pulumi.decodeOptionalInput(
        map['fallbackResult'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
