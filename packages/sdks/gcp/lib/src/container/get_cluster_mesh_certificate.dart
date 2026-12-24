// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterMeshCertificate({
  /// When enabled the GKE Workload Identity Certificates controller and node agent will be deployed in the cluster.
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
