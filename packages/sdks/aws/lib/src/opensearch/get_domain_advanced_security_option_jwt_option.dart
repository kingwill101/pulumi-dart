// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainAdvancedSecurityOptionJwtOption({
  /// Enabled disabled toggle for off-peak update window
  required final pulumi.Input<bool> enabled,

  /// URL endpoint that hosts the JSON Web Key Set (JWKS) containing public keys used to verify JWT signatures.
  required final pulumi.Input<String> jwksUrl,

  /// PEM-encoded public key used to verify JWT signatures.
  required final pulumi.Input<String> publicKey,

  /// Attribute that contains the backend role identifier (such as group name or group ID) in IAM Identity Center.
  required final pulumi.Input<String> rolesKey,

  /// Attribute that contains the subject identifier (such as username, user ID, or email) in IAM Identity Center.
  required final pulumi.Input<String> subjectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'jwksUrl': jwksUrl,
      'publicKey': publicKey,
      'rolesKey': rolesKey,
      'subjectKey': subjectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      jwksUrl: pulumi.decodeInput(map['jwksUrl'], pulumi.decodeString),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
      rolesKey: pulumi.decodeInput(map['rolesKey'], pulumi.decodeString),
      subjectKey: pulumi.decodeInput(map['subjectKey'], pulumi.decodeString),
    );
  }
}
