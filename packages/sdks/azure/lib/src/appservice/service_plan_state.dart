// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServicePlan resources.
class const ServicePlanState({
  /// The ID of the App Service Environment to create this Service Plan in.
  ///
  /// &gt; **Note:** Requires an Isolated SKU for `azure.appservice.EnvironmentV3`, supported values include `I1v2`, `I1mv2`, `I2v2`, `I2mv2`, `I3v2`, `I3mv2`, `I4v2`, `I4mv2`, `I5v2`, `I5mv2`, and `I6v2`.
  final pulumi.Input<String?>? appServiceEnvironmentId,

  /// A string representing the Kind of Service Plan.
  final pulumi.Input<String?>? kind,

  /// The Azure Region where the Service Plan should exist. Changing this forces a new Service Plan to be created.
  final pulumi.Input<String?>? location,

  /// The maximum number of workers to use in an Elastic SKU Plan or Premium Plan that have `premiumPlanAutoScaleEnabled` set to `true`. Cannot be set unless using an Elastic or Premium SKU.
  final pulumi.Input<int?>? maximumElasticWorkerCount,

  /// The name which should be used for this Service Plan. Changing this forces a new Service Plan to be created.
  final pulumi.Input<String?>? name,

  /// The O/S type for the App Services to be hosted in this plan. Possible values include `Windows`, `Linux`, and `WindowsContainer`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? osType,

  /// Should Per Site Scaling be enabled. Defaults to `false`.
  final pulumi.Input<bool?>? perSiteScalingEnabled,

  /// Should automatic scaling be enabled for the Premium SKU Plan. Defaults to `false`. Cannot be set unless using a Premium SKU.
  final pulumi.Input<bool?>? premiumPlanAutoScaleEnabled,

  /// Whether this is a reserved Service Plan Type. `true` if `osType` is `Linux`, otherwise `false`.
  final pulumi.Input<bool?>? reserved,

  /// The name of the Resource Group where the Service Plan should exist. Changing this forces a new Service Plan to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The SKU for the plan. Possible values include `B1`, `B2`, `B3`, `D1`, `F1`, `I1`, `I2`, `I3`, `I1v2`, `I1mv2`, `I2v2`, `I2mv2`, `I3v2`, `I3mv2`, `I4v2`, `I4mv2`, `I5v2`, `I5mv2`, `I6v2`, `P1v2`, `P2v2`, `P3v2`, `P0v3`, `P1v3`, `P2v3`, `P3v3`, `P1mv3`, `P2mv3`, `P3mv3`, `P4mv3`, `P5mv3`, `P0v4`, `P1v4`, `P2v4`, `P3v4`, `P1mv4`, `P2mv4`, `P3mv4`, `P4mv4`, `P5mv4`, `S1`, `S2`, `S3`, `SHARED`, `EP1`, `EP2`, `EP3`, `FC1`, `WS1`, `WS2`, `WS3`, and `Y1`.
  ///
  /// &gt; **Note:** Isolated SKUs (`I1`, `I2`, `I3`, `I1v2`, `I1mv2`, `I2v2`, `I2mv2`, `I3v2`, `I3mv2`) can only be used with App Service Environments
  ///
  /// &gt; **Note:** Elastic and Consumption SKUs (`Y1`, `FC1`, `EP1`, `EP2`, and `EP3`) are for use with Function Apps.
  ///
  /// &gt; **Note:** Hosting Azure Functions on Linux using the Consumption plan will be retired after September 30, 2028. It is recommended to use the Flex Consumption plan for Linux Function Apps. See [here](https://learn.microsoft.com/en-us/azure/azure-functions/consumption-plan) for more information.
  final pulumi.Input<String?>? skuName,

  /// A mapping of tags which should be assigned to the AppService.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The number of Workers (instances) to be allocated.
  final pulumi.Input<int?>? workerCount,

  /// Should the Service Plan balance across Availability Zones in the region.
  ///
  /// &gt; **Note:** If this setting is set to `true` and the `workerCount` value is specified, it should be set to a multiple of the number of availability zones in the region. Please see the Azure documentation for the number of Availability Zones in your region.
  ///
  /// &gt; **Note:** `zoneBalancingEnabled` can only be set to `true` on Consumption, Premium, Isolated, or Workflow SKUs. It can be disabled. To enable it, the `workerCount` must be greater than `1`, and the Service Plan must support more than one availability zone. In all other cases, changing this forces a new resource to be created. For more information, please see the [Availability Zone Support](https://learn.microsoft.com/en-us/azure/reliability/reliability-app-service?tabs=azurecli&pivots=free-shared-basic#availability-zone-support).
  final pulumi.Input<bool?>? zoneBalancingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceEnvironmentId': ?appServiceEnvironmentId,
      'kind': ?kind,
      'location': ?location,
      'maximumElasticWorkerCount': ?maximumElasticWorkerCount,
      'name': ?name,
      'osType': ?osType,
      'perSiteScalingEnabled': ?perSiteScalingEnabled,
      'premiumPlanAutoScaleEnabled': ?premiumPlanAutoScaleEnabled,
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
      appServiceEnvironmentId: pulumi.decodeOptionalInput(
        map['appServiceEnvironmentId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maximumElasticWorkerCount: pulumi.decodeOptionalInput(
        map['maximumElasticWorkerCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      perSiteScalingEnabled: pulumi.decodeOptionalInput(
        map['perSiteScalingEnabled'],
        pulumi.decodeBool,
      ),
      premiumPlanAutoScaleEnabled: pulumi.decodeOptionalInput(
        map['premiumPlanAutoScaleEnabled'],
        pulumi.decodeBool,
      ),
      reserved: pulumi.decodeOptionalInput(map['reserved'], pulumi.decodeBool),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workerCount: pulumi.decodeOptionalInput(
        map['workerCount'],
        pulumi.decodeInt,
      ),
      zoneBalancingEnabled: pulumi.decodeOptionalInput(
        map['zoneBalancingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
