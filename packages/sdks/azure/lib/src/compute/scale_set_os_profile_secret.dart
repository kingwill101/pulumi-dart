// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_set_os_profile_secret_vault_certificate.dart';

class const ScaleSetOsProfileSecret({
  /// Specifies the key vault to use.
  required final pulumi.Input<String> sourceVaultId,

  /// (Required, on Windows machines) One or more `vaultCertificates` blocks as defined below.
  final pulumi.Input<List<ScaleSetOsProfileSecretVaultCertificate>?>?
  vaultCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceVaultId': sourceVaultId,
      'vaultCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScaleSetOsProfileSecretVaultCertificate>,
            List<Map<String, dynamic>>
          >(
            vaultCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  ScaleSetOsProfileSecretVaultCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceVaultId: pulumi.decodeInput(
        map['sourceVaultId'],
        pulumi.decodeString,
      ),
      vaultCertificates: pulumi.decodeOptionalInput(
        map['vaultCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ScaleSetOsProfileSecretVaultCertificate.fromMap,
        ),
      ),
    );
  }
}
