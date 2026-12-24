// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'psc_config_response.dart';
import 'psc_connection_response.dart';

/// Result data returned by getServiceConnectionPolicy.
class const GetServiceConnectionPolicyResult({
  /// Time when the ServiceConnectionMap was created.
  final String? createTime,

  /// A description of this resource.
  final String? description,

  /// Optional. The etag is computed by the server, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// The type of underlying resources used to create the connection.
  final String? infrastructure,

  /// User-defined labels.
  final Map<String, String>? labels,

  /// Immutable. The name of a ServiceConnectionPolicy. Format: projects/{project}/locations/{location}/serviceConnectionPolicies/{service_connection_policy} See: https://google.aip.dev/122#fields-representing-resource-names
  final String? name,

  /// The resource path of the consumer network. Example: - projects/{projectNumOrId}/global/networks/{resourceId}.
  final String? network,

  /// Configuration used for Private Service Connect connections. Used when Infrastructure is PSC.
  final PscConfigResponse? pscConfig,

  /// [Output only] Information about each Private Service Connect connection.
  final List<PscConnectionResponse>? pscConnections,

  /// The service class identifier for which this ServiceConnectionPolicy is for. The service class identifier is a unique, symbolic representation of a ServiceClass. It is provided by the Service Producer. Google services have a prefix of gcp. For example, gcp-cloud-sql. 3rd party services do not. For example, test-service-a3dfcx.
  final String? serviceClass,

  /// Time when the ServiceConnectionMap was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'etag': ?etag,
      'infrastructure': ?infrastructure,
      'labels': ?labels,
      'name': ?name,
      'network': ?network,
      'pscConfig': ?pscConfig?.toMap(),
      'pscConnections': ?switch (pscConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PscConnectionResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'serviceClass': ?serviceClass,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      infrastructure: pulumi.decodeOptional(
        map['infrastructure'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      pscConfig: pulumi.decodeNullableObject(
        map['pscConfig'],
        PscConfigResponse.fromMap,
      ),
      pscConnections: pulumi.decodeOptional(
        map['pscConnections'],
        (value) =>
            pulumi.decodeObjectList(value, PscConnectionResponse.fromMap),
      ),
      serviceClass: pulumi.decodeOptional(
        map['serviceClass'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
