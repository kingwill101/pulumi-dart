// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_sku.dart';

/// {@template pulumi_appservice_plan_plan_args_doc}
/// The set of arguments for Plan.
/// {@endtemplate}
/// {@macro pulumi_appservice_plan_plan_args_doc}
class const PlanArgs({
  /// The ID of the App Service Environment where the App Service Plan should be located. Changing forces a new resource to be created.
  ///
  /// &gt; **NOTE:** Attaching to an App Service Environment requires the App Service Plan use a `Premium` SKU (when using an ASEv1) and the `Isolated` SKU (for an ASEv2).
  final pulumi.Input<String?>? appServiceEnvironmentId,

  /// Whether to create a xenon App Service Plan.
  final pulumi.Input<bool?>? isXenon,

  /// The kind of the App Service Plan to create. Possible values are `Windows` (also available as `App`), `Linux`, `elastic` (for Premium Consumption), `xenon` and `FunctionApp` (for a Consumption Plan). Defaults to `Windows`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** When creating a `Linux` App Service Plan, the `reserved` field must be set to `true`, and when creating a `Windows`/`app` App Service Plan the `reserved` field must be set to `false`.
  final pulumi.Input<String?>? kind,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The maximum number of total workers allowed for this ElasticScaleEnabled App Service Plan.
  final pulumi.Input<int?>? maximumElasticWorkerCount,

  /// Specifies the name of the App Service Plan component. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Can Apps assigned to this App Service Plan be scaled independently? If set to `false` apps assigned to this plan will scale to all instances of the plan.
  final pulumi.Input<bool?>? perSiteScaling,

  /// Is this App Service Plan `Reserved`.
  final pulumi.Input<bool?>? reserved,

  /// The name of the resource group in which to create the App Service Plan component. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `sku` block as documented below.
  required final pulumi.Input<PlanSku> sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies if the App Service Plan should be Zone Redundant. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** Requires either `PremiumV2` or `PremiumV3` SKU and that at least 3 instances. For more information, please see the [App Service Team Blog](https://azure.github.io/AppService/2021/08/25/App-service-support-for-availability-zones.html).
  final pulumi.Input<bool?>? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceEnvironmentId': ?appServiceEnvironmentId,
      'isXenon': ?isXenon,
      'kind': ?kind,
      'location': ?location,
      'maximumElasticWorkerCount': ?maximumElasticWorkerCount,
      'name': ?name,
      'perSiteScaling': ?perSiteScaling,
      'reserved': ?reserved,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<PlanSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceEnvironmentId: pulumi.decodeOptionalInput(
        map['appServiceEnvironmentId'],
        pulumi.decodeString,
      ),
      isXenon: pulumi.decodeOptionalInput(map['isXenon'], pulumi.decodeBool),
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
      perSiteScaling: pulumi.decodeOptionalInput(
        map['perSiteScaling'],
        pulumi.decodeBool,
      ),
      reserved: pulumi.decodeOptionalInput(map['reserved'], pulumi.decodeBool),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], PlanSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneRedundant: pulumi.decodeOptionalInput(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
