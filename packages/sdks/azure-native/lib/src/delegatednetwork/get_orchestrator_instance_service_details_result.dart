// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'controller_details_response.dart';
import 'orchestrator_identity_response.dart';

/// Result data returned by getOrchestratorInstanceServiceDetails.
class const GetOrchestratorInstanceServiceDetailsResult({
  /// K8s APIServer url. Either one of apiServerEndpoint or privateLinkResourceId can be specified
  final String? apiServerEndpoint,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// RootCA certificate of kubernetes cluster base64 encoded
  final String? clusterRootCA,

  /// Properties of the controller.
  final ControllerDetailsResponse? controllerDetails,

  /// An identifier that represents the resource.
  final String? id,

  /// The identity of the orchestrator
  final OrchestratorIdentityResponse? identity,

  /// The kind of workbook. Choices are user and shared.
  final String? kind,

  /// Location of the resource.
  final String? location,

  /// The name of the resource.
  final String? name,

  /// AAD ID used with apiserver
  final String? orchestratorAppId,

  /// TenantID of server App ID
  final String? orchestratorTenantId,

  /// private link arm resource id. Either one of apiServerEndpoint or privateLinkResourceId can be specified
  final String? privateLinkResourceId,

  /// The current state of orchestratorInstance resource.
  final String? provisioningState,

  /// Resource guid.
  final String? resourceGuid,

  /// The resource tags.
  final Map<String, String>? tags,

  /// The type of resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiServerEndpoint': ?apiServerEndpoint,
      'azureApiVersion': ?azureApiVersion,
      'clusterRootCA': ?clusterRootCA,
      'controllerDetails': ?controllerDetails?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'orchestratorAppId': ?orchestratorAppId,
      'orchestratorTenantId': ?orchestratorTenantId,
      'privateLinkResourceId': ?privateLinkResourceId,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiServerEndpoint: pulumi.decodeOptional(
        map['apiServerEndpoint'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterRootCA: pulumi.decodeOptional(
        map['clusterRootCA'],
        pulumi.decodeString,
      ),
      controllerDetails: pulumi.decodeNullableObject(
        map['controllerDetails'],
        ControllerDetailsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        OrchestratorIdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      orchestratorAppId: pulumi.decodeOptional(
        map['orchestratorAppId'],
        pulumi.decodeString,
      ),
      orchestratorTenantId: pulumi.decodeOptional(
        map['orchestratorTenantId'],
        pulumi.decodeString,
      ),
      privateLinkResourceId: pulumi.decodeOptional(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
