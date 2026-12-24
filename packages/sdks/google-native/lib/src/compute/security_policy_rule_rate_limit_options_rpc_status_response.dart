// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Simplified google.rpc.Status type (omitting details).
class const SecurityPolicyRuleRateLimitOptionsRpcStatusResponse({
  /// The status code, which should be an enum value of google.rpc.Code.
  required final pulumi.Input<int> code,

  /// A developer-facing error message, which should be in English.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'message': message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeInt),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
