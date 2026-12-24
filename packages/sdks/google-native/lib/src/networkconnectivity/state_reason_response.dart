// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The reason a spoke is inactive.
class const StateReasonResponse({
  /// The code associated with this reason.
  required final pulumi.Input<String> code,

  /// Human-readable details about this reason.
  required final pulumi.Input<String> message,

  /// Additional information provided by the user in the RejectSpoke call.
  required final pulumi.Input<String> userDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'message': message,
      'userDetails': userDetails,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      userDetails: pulumi.decodeInput(map['userDetails'], pulumi.decodeString),
    );
  }
}
