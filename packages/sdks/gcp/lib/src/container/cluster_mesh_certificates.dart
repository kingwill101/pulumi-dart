// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterMeshCertificates({
  /// Controls the issuance of workload mTLS certificates. It is enabled by default. Workload Identity is required, see workload_config.
  required final pulumi.Input<bool> enableCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableCertificates': enableCertificates};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableCertificates: pulumi.decodeInput(
        map['enableCertificates'],
        pulumi.decodeBool,
      ),
    );
  }
}
