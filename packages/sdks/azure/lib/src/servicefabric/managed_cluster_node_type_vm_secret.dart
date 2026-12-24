// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_node_type_vm_secret_certificate.dart';

class const ManagedClusterNodeTypeVmSecret({
  /// One or more `certificates` blocks as defined above.
  required final pulumi.Input<List<ManagedClusterNodeTypeVmSecretCertificate>>
  certificates,

  /// The ID of the Vault that contain the certificates.
  required final pulumi.Input<String> vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates':
          pulumi.Input.mapInputValue<
            List<ManagedClusterNodeTypeVmSecretCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedClusterNodeTypeVmSecretCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vaultId': vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedClusterNodeTypeVmSecretCertificate.fromMap,
        ),
      ),
      vaultId: pulumi.decodeInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
