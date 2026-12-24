// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServicePlan.
class const GetServicePlanResult({
  /// The ID of the App Service Environment this Service Plan is part of.
  final String? appServiceEnvironmentId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A string representing the Kind of Service Plan.
  final String? kind,

  /// The Azure Region where the Service Plan exists.
  final String? location,

  /// The maximum number of workers in use in an Elastic SKU Plan.
  final int? maximumElasticWorkerCount,
  final String? name,

  /// The O/S type for the App Services hosted in this plan.
  final String? osType,

  /// Is Per Site Scaling be enabled?
  final bool? perSiteScalingEnabled,

  /// Whether this is a reserved Service Plan Type. `true` if `osType` is `Linux`, otherwise `false`.
  final bool? reserved,
  final String? resourceGroupName,

  /// The SKU for the Service Plan.
  final String? skuName,

  /// A mapping of tags assigned to the Service Plan.
  final Map<String, String>? tags,

  /// The number of Workers (instances) allocated.
  final int? workerCount,

  /// Is the Service Plan balance across Availability Zones in the region?
  final bool? zoneBalancingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceEnvironmentId': ?appServiceEnvironmentId,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'maximumElasticWorkerCount': ?maximumElasticWorkerCount,
      'name': ?name,
      'osType': ?osType,
      'perSiteScalingEnabled': ?perSiteScalingEnabled,
      'reserved': ?reserved,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
      'workerCount': ?workerCount,
      'zoneBalancingEnabled': ?zoneBalancingEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceEnvironmentId: pulumi.decodeOptional(
        map['appServiceEnvironmentId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maximumElasticWorkerCount: pulumi.decodeOptional(
        map['maximumElasticWorkerCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      perSiteScalingEnabled: pulumi.decodeOptional(
        map['perSiteScalingEnabled'],
        pulumi.decodeBool,
      ),
      reserved: pulumi.decodeOptional(map['reserved'], pulumi.decodeBool),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workerCount: pulumi.decodeOptional(map['workerCount'], pulumi.decodeInt),
      zoneBalancingEnabled: pulumi.decodeOptional(
        map['zoneBalancingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
