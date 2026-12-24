// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Canonical service scoped to an Istio mesh. Anthos clusters running ASM &gt;= 1.6.8 will have their services ingested as this type.
class const IstioCanonicalService({
  /// The name of the canonical service underlying this service. Corresponds to the destination_canonical_service_name metric label in label in Istio metrics (https://cloud.google.com/monitoring/api/metrics_istio).
  final pulumi.Input<String?>? canonicalService,

  /// The namespace of the canonical service underlying this service. Corresponds to the destination_canonical_service_namespace metric label in Istio metrics (https://cloud.google.com/monitoring/api/metrics_istio).
  final pulumi.Input<String?>? canonicalServiceNamespace,

  /// Identifier for the Istio mesh in which this canonical service is defined. Corresponds to the mesh_uid metric label in Istio metrics (https://cloud.google.com/monitoring/api/metrics_istio).
  final pulumi.Input<String?>? meshUid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canonicalService': ?canonicalService,
      'canonicalServiceNamespace': ?canonicalServiceNamespace,
      'meshUid': ?meshUid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canonicalService: pulumi.decodeOptionalInput(
        map['canonicalService'],
        pulumi.decodeString,
      ),
      canonicalServiceNamespace: pulumi.decodeOptionalInput(
        map['canonicalServiceNamespace'],
        pulumi.decodeString,
      ),
      meshUid: pulumi.decodeOptionalInput(map['meshUid'], pulumi.decodeString),
    );
  }
}
