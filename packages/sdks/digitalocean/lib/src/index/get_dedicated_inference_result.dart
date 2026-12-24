// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_inference_model_deployment.dart';

/// Result data returned by getDedicatedInference.
class const GetDedicatedInferenceResult({
  /// The date and time when the dedicated inference endpoint was created.
  final String? createdAt,

  /// Whether the public HTTPS endpoint is enabled.
  final bool? enablePublicEndpoint,
  final String? id,

  /// The list of model deployments running on the endpoint. Each element contains:
  final List<GetDedicatedInferenceModelDeployment>? modelDeployments,

  /// The name of the dedicated inference endpoint.
  final String? name,

  /// The fully-qualified domain name of the private endpoint.
  final String? privateEndpointFqdn,

  /// The fully-qualified domain name of the public endpoint, if enabled.
  final String? publicEndpointFqdn,

  /// The region where the dedicated inference endpoint is deployed.
  final String? region,

  /// The current status of the dedicated inference endpoint.
  final String? status,

  /// The date and time when the dedicated inference endpoint was last updated.
  final String? updatedAt,

  /// The UUID of the VPC the dedicated inference endpoint is deployed in.
  final String? vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'enablePublicEndpoint': ?enablePublicEndpoint,
      'id': ?id,
      'modelDeployments': ?switch (modelDeployments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedInferenceModelDeployment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'privateEndpointFqdn': ?privateEndpointFqdn,
      'publicEndpointFqdn': ?publicEndpointFqdn,
      'region': ?region,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'vpcUuid': ?vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      enablePublicEndpoint: pulumi.decodeOptional(
        map['enablePublicEndpoint'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modelDeployments: pulumi.decodeOptional(
        map['modelDeployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceModelDeployment.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointFqdn: pulumi.decodeOptional(
        map['privateEndpointFqdn'],
        pulumi.decodeString,
      ),
      publicEndpointFqdn: pulumi.decodeOptional(
        map['publicEndpointFqdn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      vpcUuid: pulumi.decodeOptional(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
