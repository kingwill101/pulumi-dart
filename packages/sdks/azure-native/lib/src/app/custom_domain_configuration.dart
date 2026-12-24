// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_key_vault_properties.dart';

/// Configuration properties for apps environment custom domain
class const CustomDomainConfiguration({
  /// Certificate stored in Azure Key Vault.
  final pulumi.Input<CertificateKeyVaultProperties?>?
  certificateKeyVaultProperties,

  /// Certificate password
  final pulumi.Input<String?>? certificatePassword,

  /// PFX or PEM blob
  final pulumi.Input<String?>? certificateValue,

  /// Dns suffix for the environment domain
  final pulumi.Input<String?>? dnsSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateKeyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateKeyVaultProperties,
            Map<String, dynamic>
          >(certificateKeyVaultProperties, (value) => value.toMap()),
      'certificatePassword': ?certificatePassword,
      'certificateValue': ?certificateValue,
      'dnsSuffix': ?dnsSuffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateKeyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['certificateKeyVaultProperties'],
        CertificateKeyVaultProperties.fromMap,
      ),
      certificatePassword: pulumi.decodeOptionalInput(
        map['certificatePassword'],
        pulumi.decodeString,
      ),
      certificateValue: pulumi.decodeOptionalInput(
        map['certificateValue'],
        pulumi.decodeString,
      ),
      dnsSuffix: pulumi.decodeOptionalInput(
        map['dnsSuffix'],
        pulumi.decodeString,
      ),
    );
  }
}
