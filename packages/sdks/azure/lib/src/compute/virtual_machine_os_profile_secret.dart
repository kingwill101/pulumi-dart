// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_os_profile_secret_vault_certificate.dart';

class const VirtualMachineOsProfileSecret({
  /// Specifies the ID of the Key Vault to use.
  required final pulumi.Input<String> sourceVaultId,

  /// One or more `vaultCertificates` blocks as defined below.
  final pulumi.Input<List<VirtualMachineOsProfileSecretVaultCertificate>?>?
  vaultCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceVaultId': sourceVaultId,
      'vaultCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineOsProfileSecretVaultCertificate>,
            List<Map<String, dynamic>>
          >(
            vaultCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineOsProfileSecretVaultCertificate,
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
          VirtualMachineOsProfileSecretVaultCertificate.fromMap,
        ),
      ),
    );
  }
}
