// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagedDevOpsPoolVirtualMachineScaleSetFabricSecurityKeyVaultManagement({
  /// The location where the certificates are stored.
  required final pulumi.Input<String> certificateStoreLocation,

  /// The certificate store name.
  required final pulumi.Input<String> certificateStoreName,

  /// Whether the keys of the certificates are exportable.
  required final pulumi.Input<bool> keyExportEnabled,

  /// A list of certificates installed on the machines in the Managed DevOps Pool.
  required final pulumi.Input<List<String>> keyVaultCertificateIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateStoreLocation': certificateStoreLocation,
      'certificateStoreName': certificateStoreName,
      'keyExportEnabled': keyExportEnabled,
      'keyVaultCertificateIds': keyVaultCertificateIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateStoreLocation: pulumi.decodeInput(
        map['certificateStoreLocation'],
        pulumi.decodeString,
      ),
      certificateStoreName: pulumi.decodeInput(
        map['certificateStoreName'],
        pulumi.decodeString,
      ),
      keyExportEnabled: pulumi.decodeInput(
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
