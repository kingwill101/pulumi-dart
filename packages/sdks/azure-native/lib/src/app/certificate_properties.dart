// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_key_vault_properties.dart';

/// Certificate resource specific properties
class const CertificateProperties({
  /// Properties for a certificate stored in a Key Vault.
  final pulumi.Input<CertificateKeyVaultProperties?>?
  certificateKeyVaultProperties,

  /// The type of the certificate. Allowed values are `ServerSSLCertificate` and `ImagePullTrustedCA`
  final pulumi.Input<dynamic>? certificateType,

  /// Certificate password.
  final pulumi.Input<String?>? password,

  /// PFX or PEM blob
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateKeyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateKeyVaultProperties,
            Map<String, dynamic>
          >(certificateKeyVaultProperties, (value) => value.toMap()),
      'certificateType': ?certificateType,
      'password': ?password,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateKeyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['certificateKeyVaultProperties'],
        CertificateKeyVaultProperties.fromMap,
      ),
      certificateType: pulumi.decodeOptionalInput(
        map['certificateType'],
        (value) => value,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
