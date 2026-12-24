// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxTestCaseLastTestResultConversationTurnVirtualAgentOutputStatus({
  /// The status code, which should be an enum value of google.rpc.Code.
  final pulumi.Input<int?>? code,

  /// A JSON encoded list of messages that carry the error details.
  final pulumi.Input<String?>? details,

  /// A developer-facing error message.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'details': ?details,
      'message': ?message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeInt),
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
