// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Istio service scoped to an Istio mesh. Anthos clusters running ASM &lt; 1.6.8 will have their services ingested as this type.
class const MeshIstioResponse({
  /// Identifier for the mesh in which this Istio service is defined. Corresponds to the mesh_uid metric label in Istio metrics.
  required final pulumi.Input<String> meshUid,

  /// The name of the Istio service underlying this service. Corresponds to the destination_service_name metric label in Istio metrics.
  required final pulumi.Input<String> serviceName,

  /// The namespace of the Istio service underlying this service. Corresponds to the destination_service_namespace metric label in Istio metrics.
  required final pulumi.Input<String> serviceNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'meshUid': meshUid,
      'serviceName': serviceName,
      'serviceNamespace': serviceNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      meshUid: pulumi.decodeInput(map['meshUid'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      serviceNamespace: pulumi.decodeInput(
        map['serviceNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
