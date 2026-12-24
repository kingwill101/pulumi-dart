// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_engine_response.dart';
import 'basic_service_response.dart';
import 'cloud_endpoints_response.dart';
import 'cloud_run_response.dart';
import 'cluster_istio_response.dart';
import 'gke_namespace_response.dart';
import 'gke_service_response.dart';
import 'gke_workload_response.dart';
import 'istio_canonical_service_response.dart';
import 'mesh_istio_response.dart';
import 'telemetry_response.dart';

/// Result data returned by getService.
class const GetServiceResult({
  /// Type used for App Engine services.
  final AppEngineResponse? appEngine,

  /// Message that contains the service type and service labels of this service if it is a basic service. Documentation and examples here (https://cloud.google.com/stackdriver/docs/solutions/slo-monitoring/api/api-structures#basic-svc-w-basic-sli).
  final BasicServiceResponse? basicService,

  /// Type used for Cloud Endpoints services.
  final CloudEndpointsResponse? cloudEndpoints,

  /// Type used for Cloud Run services.
  final CloudRunResponse? cloudRun,

  /// Type used for Istio services that live in a Kubernetes cluster.
  final ClusterIstioResponse? clusterIstio,

  /// Custom service type.
  final Map<String, dynamic>? custom,

  /// Name used for UI elements listing this Service.
  final String? displayName,

  /// Type used for GKE Namespaces.
  final GkeNamespaceResponse? gkeNamespace,

  /// Type used for GKE Services (the Kubernetes concept of a service).
  final GkeServiceResponse? gkeService,

  /// Type used for GKE Workloads.
  final GkeWorkloadResponse? gkeWorkload,

  /// Type used for canonical services scoped to an Istio mesh. Metrics for Istio are documented here (https://istio.io/latest/docs/reference/config/metrics/)
  final IstioCanonicalServiceResponse? istioCanonicalService,

  /// Type used for Istio services scoped to an Istio mesh.
  final MeshIstioResponse? meshIstio,

  /// Resource name for this Service. The format is: projects/[PROJECT_ID_OR_NUMBER]/services/[SERVICE_ID]
  final String? name,

  /// Configuration for how to query telemetry on a Service.
  final TelemetryResponse? telemetry,

  /// Labels which have been used to annotate the service. Label keys must start with a letter. Label keys and values may contain lowercase letters, numbers, underscores, and dashes. Label keys and values have a maximum length of 63 characters, and must be less than 128 bytes in size. Up to 64 label entries may be stored. For labels which do not have a semantic value, the empty string may be supplied for the label value.
  final Map<String, String>? userLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appEngine': ?appEngine?.toMap(),
      'basicService': ?basicService?.toMap(),
      'cloudEndpoints': ?cloudEndpoints?.toMap(),
      'cloudRun': ?cloudRun?.toMap(),
      'clusterIstio': ?clusterIstio?.toMap(),
      'custom': ?custom,
      'displayName': ?displayName,
      'gkeNamespace': ?gkeNamespace?.toMap(),
      'gkeService': ?gkeService?.toMap(),
      'gkeWorkload': ?gkeWorkload?.toMap(),
      'istioCanonicalService': ?istioCanonicalService?.toMap(),
      'meshIstio': ?meshIstio?.toMap(),
      'name': ?name,
      'telemetry': ?telemetry?.toMap(),
      'userLabels': ?userLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appEngine: pulumi.decodeNullableObject(
        map['appEngine'],
        AppEngineResponse.fromMap,
      ),
      basicService: pulumi.decodeNullableObject(
        map['basicService'],
        BasicServiceResponse.fromMap,
      ),
      cloudEndpoints: pulumi.decodeNullableObject(
        map['cloudEndpoints'],
        CloudEndpointsResponse.fromMap,
      ),
      cloudRun: pulumi.decodeNullableObject(
        map['cloudRun'],
        CloudRunResponse.fromMap,
      ),
      clusterIstio: pulumi.decodeNullableObject(
        map['clusterIstio'],
        ClusterIstioResponse.fromMap,
      ),
      custom: pulumi.decodeOptional(
        map['custom'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      gkeNamespace: pulumi.decodeNullableObject(
        map['gkeNamespace'],
        GkeNamespaceResponse.fromMap,
      ),
      gkeService: pulumi.decodeNullableObject(
        map['gkeService'],
        GkeServiceResponse.fromMap,
      ),
      gkeWorkload: pulumi.decodeNullableObject(
        map['gkeWorkload'],
        GkeWorkloadResponse.fromMap,
      ),
      istioCanonicalService: pulumi.decodeNullableObject(
        map['istioCanonicalService'],
        IstioCanonicalServiceResponse.fromMap,
      ),
      meshIstio: pulumi.decodeNullableObject(
        map['meshIstio'],
        MeshIstioResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      telemetry: pulumi.decodeNullableObject(
        map['telemetry'],
        TelemetryResponse.fromMap,
      ),
      userLabels: pulumi.decodeOptional(
        map['userLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
