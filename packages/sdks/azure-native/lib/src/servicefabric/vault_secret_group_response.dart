// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';
import 'vault_certificate_response.dart';

/// Specifies set of certificates that should be installed onto the virtual machines.
class const VaultSecretGroupResponse({
  /// The relative URL of the Key Vault containing all of the certificates in VaultCertificates.
  required final pulumi.Input<SubResourceResponse> sourceVault,

  /// The list of key vault references in SourceVault which contain certificates.
  required final pulumi.Input<List<VaultCertificateResponse>> vaultCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceVault':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            sourceVault,
            (value) => value.toMap(),
          ),
      'vaultCertificates':
          pulumi.Input.mapInputValue<
            List<VaultCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            vaultCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VaultCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceVault: pulumi.decodeObjectInput(
        map['sourceVault'],
        SubResourceResponse.fromMap,
      ),
      vaultCertificates: pulumi.decodeInput(
        map['vaultCertificates'],
        (value) =>
            pulumi.decodeObjectList(value, VaultCertificateResponse.fromMap),
      ),
    );
  }
}
