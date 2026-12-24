// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_mesh_istio_service_telemetry.dart';

/// Result data returned by getMeshIstioService.
class const GetMeshIstioServiceResult({
  final String? deletionPolicy,

  /// Name used for UI elements listing this (Monitoring) Service.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? meshUid,

  /// The full REST resource name for this channel. The syntax is:
  /// `projects/[PROJECT_ID]/services/[SERVICE_ID]`.
  final String? name,
  final String? project,
  final String? serviceId,
  final String? serviceName,
  final String? serviceNamespace,

  /// Configuration for how to query telemetry on the Service. Structure is documented below.
  final List<GetMeshIstioServiceTelemetry>? telemetries,
  final Map<String, String>? userLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'id': ?id,
      'meshUid': ?meshUid,
      'name': ?name,
      'project': ?project,
      'serviceId': ?serviceId,
      'serviceName': ?serviceName,
      'serviceNamespace': ?serviceNamespace,
      'telemetries': ?switch (telemetries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMeshIstioServiceTelemetry,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'userLabels': ?userLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      meshUid: pulumi.decodeOptional(map['meshUid'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      serviceId: pulumi.decodeOptional(map['serviceId'], pulumi.decodeString),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceNamespace: pulumi.decodeOptional(
        map['serviceNamespace'],
        pulumi.decodeString,
      ),
      telemetries: pulumi.decodeOptional(
        map['telemetries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMeshIstioServiceTelemetry.fromMap,
        ),
      ),
      userLabels: pulumi.decodeOptional(
        map['userLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
