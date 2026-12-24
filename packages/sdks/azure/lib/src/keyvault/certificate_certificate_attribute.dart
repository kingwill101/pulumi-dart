// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateCertificateAttribute({
  /// The create time of the Key Vault Certificate.
  final pulumi.Input<String?>? created,

  /// whether the Key Vault Certificate is enabled.
  final pulumi.Input<bool?>? enabled,

  /// The expires time of the Key Vault Certificate.
  final pulumi.Input<String?>? expires,

  /// The not before valid time of the Key Vault Certificate.
  final pulumi.Input<String?>? notBefore,

  /// The deletion recovery level of the Key Vault Certificate.
  final pulumi.Input<String?>? recoveryLevel,

  /// The recent update time of the Key Vault Certificate.
  final pulumi.Input<String?>? updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'enabled': ?enabled,
      'expires': ?expires,
      'notBefore': ?notBefore,
      'recoveryLevel': ?recoveryLevel,
      'updated': ?updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expires: pulumi.decodeOptionalInput(map['expires'], pulumi.decodeString),
      notBefore: pulumi.decodeOptionalInput(
        map['notBefore'],
        pulumi.decodeString,
      ),
      recoveryLevel: pulumi.decodeOptionalInput(
        map['recoveryLevel'],
        pulumi.decodeString,
      ),
      updated: pulumi.decodeOptionalInput(map['updated'], pulumi.decodeString),
    );
  }
}
