// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Microsoft EntraID client application secrets
class const ClientApplicationSecretsContractResponseEntra({
  /// EntraID client application secret
  final pulumi.Input<String?>? clientSecret,

  /// EntraID client application secret expiration date.
  required final pulumi.Input<String> expiresAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientSecret': ?clientSecret,
      'expiresAt': expiresAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      expiresAt: pulumi.decodeInput(map['expiresAt'], pulumi.decodeString),
    );
  }
}
