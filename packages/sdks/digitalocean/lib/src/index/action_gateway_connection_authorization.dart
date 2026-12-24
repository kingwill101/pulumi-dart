// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActionGatewayConnectionAuthorization({
  /// (Sensitive) The URL the account holder opens to authorize the provider. Share it only with the intended account holder.
  final pulumi.Input<String?>? connectUrl,

  /// When the authorization link expires.
  final pulumi.Input<String?>? expiresAt,

  /// The status of the authorization.
  final pulumi.Input<String?>? status,

  /// (Sensitive) The code the account holder confirms during authorization.
  final pulumi.Input<String?>? verificationCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectUrl': ?connectUrl,
      'expiresAt': ?expiresAt,
      'status': ?status,
      'verificationCode': ?verificationCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectUrl: pulumi.decodeOptionalInput(
        map['connectUrl'],
        pulumi.decodeString,
      ),
      expiresAt: pulumi.decodeOptionalInput(
        map['expiresAt'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      verificationCode: pulumi.decodeOptionalInput(
        map['verificationCode'],
        pulumi.decodeString,
      ),
    );
  }
}
