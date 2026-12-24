// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedDevOpsPoolVirtualMachineScaleSetFabricSecurityKeyVaultManagement({
  /// Specifies where to store certificates on the machine.
  final pulumi.Input<String?>? certificateStoreLocation,

  /// Name of the certificate store to use on the machine. Possible values are `My` and `Root`.
  final pulumi.Input<String?>? certificateStoreName,

  /// Defines if the key of the certificates should be exportable. Defaults to `false`.
  final pulumi.Input<bool?>? keyExportEnabled,

  /// A list of `versionlessId` from Azure Key vault certificates to install on all machines in the pool.
  required final pulumi.Input<List<String>> keyVaultCertificateIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateStoreLocation': ?certificateStoreLocation,
      'certificateStoreName': ?certificateStoreName,
      'keyExportEnabled': ?keyExportEnabled,
      'keyVaultCertificateIds': keyVaultCertificateIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateStoreLocation: pulumi.decodeOptionalInput(
        map['certificateStoreLocation'],
        pulumi.decodeString,
      ),
      certificateStoreName: pulumi.decodeOptionalInput(
        map['certificateStoreName'],
        pulumi.decodeString,
      ),
      keyExportEnabled: pulumi.decodeOptionalInput(
        map['keyExportEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultCertificateIds: pulumi.decodeInput(
        map['keyVaultCertificateIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
