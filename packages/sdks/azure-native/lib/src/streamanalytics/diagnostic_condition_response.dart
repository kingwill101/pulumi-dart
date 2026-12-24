// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Condition applicable to the resource, or to the job overall, that warrant customer attention.
class const DiagnosticConditionResponse({
  /// The opaque diagnostic code.
  required final pulumi.Input<String> code,

  /// The human-readable message describing the condition in detail. Localized in the Accept-Language of the client request.
  required final pulumi.Input<String> message,

  /// The UTC timestamp of when the condition started. Customers should be able to find a corresponding event in the ops log around this time.
  required final pulumi.Input<String> since,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'message': message, 'since': since};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      since: pulumi.decodeInput(map['since'], pulumi.decodeString),
    );
  }
}
