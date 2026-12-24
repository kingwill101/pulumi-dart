// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';
import 'vault_certificate.dart';

/// Specifies set of certificates that should be installed onto the virtual machines.
class const VaultSecretGroup({
  /// The relative URL of the Key Vault containing all of the certificates in VaultCertificates.
  required final pulumi.Input<SubResource> sourceVault,

  /// The list of key vault references in SourceVault which contain certificates.
  required final pulumi.Input<List<VaultCertificate>> vaultCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceVault':
          pulumi.Input.mapInputValue<SubResource, Map<String, dynamic>>(
            sourceVault,
            (value) => value.toMap(),
          ),
      'vaultCertificates':
          pulumi.Input.mapInputValue<
            List<VaultCertificate>,
            List<Map<String, dynamic>>
          >(
            vaultCertificates,
            (value) =>
                pulumi.Input.encodeList<VaultCertificate, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceVault: pulumi.decodeObjectInput(
        map['sourceVault'],
        SubResource.fromMap,
      ),
      vaultCertificates: pulumi.decodeInput(
        map['vaultCertificates'],
        (value) => pulumi.decodeObjectList(value, VaultCertificate.fromMap),
      ),
    );
  }
}
