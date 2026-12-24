import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_online_deployment_response.dart';
import 'managed_online_deployment_response.dart';
import 'managed_service_identity_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getOnlineDeployment.
class const GetOnlineDeploymentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Managed service identity (system assigned and/or user assigned identities)
  final ManagedServiceIdentityResponse? identity,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// [Required] Additional attributes of the entity.
  final dynamic properties,

  /// Sku details required for ARM contract for Autoscaling.
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetOnlineDeploymentResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetOnlineDeploymentResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'properties': ?properties,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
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
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'endpointComputeType' wire property.
sealed class GetOnlineDeploymentResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetOnlineDeploymentResultPropertiesUnion item => item,
    KubernetesOnlineDeploymentResponse item =>
      GetOnlineDeploymentResultPropertiesUnionAsKubernetesOnlineDeploymentResponse(
        item,
      ),
    ManagedOnlineDeploymentResponse item =>
      GetOnlineDeploymentResultPropertiesUnionAsManagedOnlineDeploymentResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetOnlineDeploymentResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetOnlineDeploymentResultPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['endpointComputeType']) {
    'Kubernetes' =>
      GetOnlineDeploymentResultPropertiesUnionAsKubernetesOnlineDeploymentResponse(
        KubernetesOnlineDeploymentResponse.fromMap(map),
      ),
    'Managed' =>
      GetOnlineDeploymentResultPropertiesUnionAsManagedOnlineDeploymentResponse(
        ManagedOnlineDeploymentResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetOnlineDeploymentResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetOnlineDeploymentResultPropertiesUnionAsKubernetesOnlineDeploymentResponse(
  final KubernetesOnlineDeploymentResponse value,
) extends GetOnlineDeploymentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointComputeType': 'Kubernetes',
    ...value.toMap(),
  };
}

final class const GetOnlineDeploymentResultPropertiesUnionAsManagedOnlineDeploymentResponse(
  final ManagedOnlineDeploymentResponse value,
) extends GetOnlineDeploymentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointComputeType': 'Managed',
    ...value.toMap(),
  };
}
