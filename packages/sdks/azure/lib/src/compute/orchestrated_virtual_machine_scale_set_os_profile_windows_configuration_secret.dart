// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'orchestrated_virtual_machine_scale_set_os_profile_windows_configuration_secret_certificate.dart';

class const OrchestratedVirtualMachineScaleSetOsProfileWindowsConfigurationSecret({
  /// One or more `certificate` blocks as defined above.
  required final pulumi.Input<
    List<
      OrchestratedVirtualMachineScaleSetOsProfileWindowsConfigurationSecretCertificate
    >
  >
  certificates,

  /// The ID of the Key Vault from which all Secrets should be sourced.
  required final pulumi.Input<String> keyVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates':
          pulumi.Input.mapInputValue<
            List<
              OrchestratedVirtualMachineScaleSetOsProfileWindowsConfigurationSecretCertificate
            >,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  OrchestratedVirtualMachineScaleSetOsProfileWindowsConfigurationSecretCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyVaultId': keyVaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          OrchestratedVirtualMachineScaleSetOsProfileWindowsConfigurationSecretCertificate
              .fromMap,
        ),
      ),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
    );
  }
}
