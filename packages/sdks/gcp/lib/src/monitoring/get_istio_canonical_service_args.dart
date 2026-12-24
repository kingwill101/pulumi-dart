// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_get_istio_canonical_service_get_istio_canonical_service_args_doc}
/// Arguments for getIstioCanonicalService.
/// {@endtemplate}
/// {@macro pulumi_monitoring_get_istio_canonical_service_get_istio_canonical_service_args_doc}
class const GetIstioCanonicalServiceArgs({
  /// The name of the canonical service underlying this service.
  /// Corresponds to the destinationCanonicalServiceName metric label in label in Istio metrics.
  ///
  /// - - -
  ///
  /// Other optional fields include:
  required final pulumi.Input<String> canonicalService,

  /// The namespace of the canonical service underlying this service.
  /// Corresponds to the destinationCanonicalServiceNamespace metric label in Istio metrics.
  required final pulumi.Input<String> canonicalServiceNamespace,

  /// Identifier for the mesh in which this Istio service is defined.
  /// Corresponds to the meshUid metric label in Istio metrics.
  required final pulumi.Input<String> meshUid,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canonicalService': canonicalService,
      'canonicalServiceNamespace': canonicalServiceNamespace,
      'meshUid': meshUid,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canonicalService: pulumi.decodeInput(
        map['canonicalService'],
        pulumi.decodeString,
      ),
      canonicalServiceNamespace: pulumi.decodeInput(
        map['canonicalServiceNamespace'],
        pulumi.decodeString,
      ),
      meshUid: pulumi.decodeInput(map['meshUid'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
