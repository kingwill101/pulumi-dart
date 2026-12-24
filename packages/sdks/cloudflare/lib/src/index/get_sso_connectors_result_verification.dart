// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSsoConnectorsResultVerification({
  /// DNS verification code. Add this entire string to the DNS TXT record of the email domain to validate ownership.
  required final pulumi.Input<String> code,

  /// The status of the verification code from the verification process.
  /// Available values: "awaiting", "pending", "failed", "verified".
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
