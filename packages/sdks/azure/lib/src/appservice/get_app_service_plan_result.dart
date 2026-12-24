// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_service_plan_sku.dart';

/// Result data returned by getAppServicePlan.
class const GetAppServicePlanResult({
  /// The ID of the App Service Environment where the App Service Plan is located.
  final String? appServiceEnvironmentId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A flag that indicates if it's a xenon plan (support for Windows Container)
  final bool? isXenon,

  /// The Operating System type of the App Service Plan
  final String? kind,

  /// The Azure location where the App Service Plan exists
  final String? location,

  /// The maximum number of total workers allowed for this ElasticScaleEnabled App Service Plan.
  final int? maximumElasticWorkerCount,

  /// The maximum number of workers supported with the App Service Plan's sku.
  final int? maximumNumberOfWorkers,
  final String? name,

  /// Can Apps assigned to this App Service Plan be scaled independently?
  final bool? perSiteScaling,

  /// Is this App Service Plan `Reserved`?
  final bool? reserved,
  final String? resourceGroupName,

  /// A `sku` block as documented below.
  final GetAppServicePlanSku? sku,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// App Service Plan perform availability zone balancing.
  final bool? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceEnvironmentId': ?appServiceEnvironmentId,
      'id': ?id,
      'isXenon': ?isXenon,
      'kind': ?kind,
      'location': ?location,
      'maximumElasticWorkerCount': ?maximumElasticWorkerCount,
      'maximumNumberOfWorkers': ?maximumNumberOfWorkers,
      'name': ?name,
      'perSiteScaling': ?perSiteScaling,
      'reserved': ?reserved,
      'resourceGroupName': ?resourceGroupName,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceEnvironmentId: pulumi.decodeOptional(
        map['appServiceEnvironmentId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isXenon: pulumi.decodeOptional(map['isXenon'], pulumi.decodeBool),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maximumElasticWorkerCount: pulumi.decodeOptional(
        map['maximumElasticWorkerCount'],
        pulumi.decodeInt,
      ),
      maximumNumberOfWorkers: pulumi.decodeOptional(
        map['maximumNumberOfWorkers'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      perSiteScaling: pulumi.decodeOptional(
        map['perSiteScaling'],
        pulumi.decodeBool,
      ),
      reserved: pulumi.decodeOptional(map['reserved'], pulumi.decodeBool),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        GetAppServicePlanSku.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneRedundant: pulumi.decodeOptional(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
