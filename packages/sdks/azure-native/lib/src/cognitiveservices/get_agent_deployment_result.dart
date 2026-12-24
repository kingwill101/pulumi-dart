import 'package:pulumi/pulumi.dart' as pulumi;

import 'hosted_agent_deployment_response.dart';
import 'managed_agent_deployment_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAgentDeployment.
class const GetAgentDeploymentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// [Required] Additional attributes of the entity.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetAgentDeploymentResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetAgentDeploymentResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'deploymentType' wire property.
sealed class GetAgentDeploymentResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetAgentDeploymentResultPropertiesUnion item => item,
    HostedAgentDeploymentResponse item =>
      GetAgentDeploymentResultPropertiesUnionAsHostedAgentDeploymentResponse(
        item,
      ),
    ManagedAgentDeploymentResponse item =>
      GetAgentDeploymentResultPropertiesUnionAsManagedAgentDeploymentResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetAgentDeploymentResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetAgentDeploymentResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['deploymentType']) {
    'Hosted' =>
      GetAgentDeploymentResultPropertiesUnionAsHostedAgentDeploymentResponse(
        HostedAgentDeploymentResponse.fromMap(map),
      ),
    'Managed' =>
      GetAgentDeploymentResultPropertiesUnionAsManagedAgentDeploymentResponse(
        ManagedAgentDeploymentResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetAgentDeploymentResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetAgentDeploymentResultPropertiesUnionAsHostedAgentDeploymentResponse(
  final HostedAgentDeploymentResponse value,
) extends GetAgentDeploymentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'deploymentType': 'Hosted',
    ...value.toMap(),
  };
}

final class const GetAgentDeploymentResultPropertiesUnionAsManagedAgentDeploymentResponse(
  final ManagedAgentDeploymentResponse value,
) extends GetAgentDeploymentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'deploymentType': 'Managed',
    ...value.toMap(),
  };
}
