// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetActionGatewayConnectionAuthorization({
  /// (Sensitive) The URL the account holder opens to authorize the provider.
  required final pulumi.Input<String> connectUrl,

  /// When the authorization link expires.
  required final pulumi.Input<String> expiresAt,

  /// The status of the authorization.
  required final pulumi.Input<String> status,

  /// (Sensitive) The code the account holder confirms during authorization.
  required final pulumi.Input<String> verificationCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectUrl': connectUrl,
      'expiresAt': expiresAt,
      'status': status,
      'verificationCode': verificationCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectUrl: pulumi.decodeInput(map['connectUrl'], pulumi.decodeString),
      expiresAt: pulumi.decodeInput(map['expiresAt'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      verificationCode: pulumi.decodeInput(
        map['verificationCode'],
        pulumi.decodeString,
      ),
    );
  }
}
