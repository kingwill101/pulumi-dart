// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_server_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDeployment.
class const GetDeploymentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The custom metadata defined for API catalog entities.
  final dynamic customProperties,

  /// API center-scoped definition resource ID.
  final String? definitionId,

  /// Description of the deployment.
  final String? description,

  /// API center-scoped environment resource ID.
  final String? environmentId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The deployment server
  final DeploymentServerResponse? server,

  /// State of API deployment.
  final String? state,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// API deployment title
  final String? title,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customProperties': ?customProperties,
      'definitionId': ?definitionId,
      'description': ?description,
      'environmentId': ?environmentId,
      'id': ?id,
      'name': ?name,
      'server': ?server?.toMap(),
      'state': ?state,
      'systemData': ?systemData?.toMap(),
      'title': ?title,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customProperties: pulumi.decodeOptional(
        map['customProperties'],
        (value) => value,
      ),
      definitionId: pulumi.decodeOptional(
        map['definitionId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptional(
        map['environmentId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      server: pulumi.decodeNullableObject(
        map['server'],
        DeploymentServerResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
