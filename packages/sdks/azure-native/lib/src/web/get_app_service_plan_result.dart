// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_identity_response.dart';
import 'extended_location_response.dart';
import 'hosting_environment_profile_response.dart';
import 'install_script_response.dart';
import 'kube_environment_profile_response.dart';
import 'managed_service_identity_response.dart';
import 'registry_adapter_response.dart';
import 'server_farm_network_settings_response.dart';
import 'sku_description_response.dart';
import 'storage_mount_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAppServicePlan.
class const GetAppServicePlanResult({
  /// If &lt;code&gt;true&lt;/code&gt;, this App Service Plan will attempt to scale asynchronously if there are insufficient workers to scale synchronously.
  /// If &lt;code&gt;false&lt;/code&gt;, this App Service Plan will only attempt sync scaling.
  final bool? asyncScalingEnabled,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// ServerFarm supports ElasticScale. Apps in this plan will scale as if the ServerFarm was ElasticPremium sku
  final bool? elasticScaleEnabled,

  /// Extended Location.
  final ExtendedLocationResponse? extendedLocation,

  /// The time when the server farm free offer expires.
  final String? freeOfferExpirationTime,

  /// Geographical location for the App Service plan.
  final String? geoRegion,

  /// Specification for the App Service Environment to use for the App Service plan.
  final HostingEnvironmentProfileResponse? hostingEnvironmentProfile,

  /// If Hyper-V container app service plan &lt;code&gt;true&lt;/code&gt;, &lt;code&gt;false&lt;/code&gt; otherwise.
  final bool? hyperV,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Managed service identity.
  final ManagedServiceIdentityResponse? identity,

  /// Install scripts associated with this App Service plan.
  final List<InstallScriptResponse>? installScripts,

  /// Whether this server farm is in custom mode.
  final bool? isCustomMode,

  /// If &lt;code&gt;true&lt;/code&gt;, this App Service Plan owns spot instances.
  final bool? isSpot,

  /// Obsolete: If Hyper-V container app service plan &lt;code&gt;true&lt;/code&gt;, &lt;code&gt;false&lt;/code&gt; otherwise.
  final bool? isXenon,

  /// Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  final String? kind,

  /// Specification for the Kubernetes Environment to use for the App Service plan.
  final KubeEnvironmentProfileResponse? kubeEnvironmentProfile,

  /// The geo-location where the resource lives
  final String? location,

  /// Maximum number of total workers allowed for this ElasticScaleEnabled App Service Plan
  final int? maximumElasticWorkerCount,

  /// Maximum number of instances that can be assigned to this App Service plan.
  final int? maximumNumberOfWorkers,

  /// The name of the resource
  final String? name,

  /// All network settings for the server farm.
  final ServerFarmNetworkSettingsResponse? network,

  /// Number of apps assigned to this App Service plan.
  final int? numberOfSites,

  /// The number of instances that are assigned to this App Service plan.
  final int? numberOfWorkers,

  /// If &lt;code&gt;true&lt;/code&gt;, apps assigned to this App Service plan can be scaled independently.
  /// If &lt;code&gt;false&lt;/code&gt;, apps assigned to this App Service plan will scale to all instances of the plan.
  final bool? perSiteScaling,

  /// Identity to use by platform for various features and integrations using managed identity.
  final DefaultIdentityResponse? planDefaultIdentity,

  /// Provisioning state of the App Service Plan.
  final String? provisioningState,

  /// If &lt;code&gt;true&lt;/code&gt;, RDP access is enabled for this App Service plan. Only applicable for IsCustomMode ASPs.
  /// If &lt;code&gt;false&lt;/code&gt;, RDP access is disabled.
  final bool? rdpEnabled,

  /// Registry adapters associated with this App Service plan.
  final List<RegistryAdapterResponse>? registryAdapters,

  /// If Linux app service plan &lt;code&gt;true&lt;/code&gt;, &lt;code&gt;false&lt;/code&gt; otherwise.
  final bool? reserved,

  /// Resource group of the App Service plan.
  final String? resourceGroup,

  /// Description of a SKU for a scalable resource.
  final SkuDescriptionResponse? sku,

  /// The time when the server farm expires. Valid only if it is a spot server farm.
  final String? spotExpirationTime,

  /// App Service plan status.
  final String? status,

  /// Storage mounts associated with this App Service plan.
  final List<StorageMountResponse>? storageMounts,

  /// App Service plan subscription.
  final String? subscription,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Scaling worker count.
  final int? targetWorkerCount,

  /// Scaling worker size ID.
  final int? targetWorkerSizeId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Target worker tier assigned to the App Service plan.
  final String? workerTierName,

  /// If &lt;code&gt;true&lt;/code&gt;, this App Service Plan will perform availability zone balancing.
  /// If &lt;code&gt;false&lt;/code&gt;, this App Service Plan will not perform availability zone balancing.
  final bool? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncScalingEnabled': ?asyncScalingEnabled,
      'azureApiVersion': ?azureApiVersion,
      'elasticScaleEnabled': ?elasticScaleEnabled,
      'extendedLocation': ?extendedLocation?.toMap(),
      'freeOfferExpirationTime': ?freeOfferExpirationTime,
      'geoRegion': ?geoRegion,
      'hostingEnvironmentProfile': ?hostingEnvironmentProfile?.toMap(),
      'hyperV': ?hyperV,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'installScripts': ?switch (installScripts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<InstallScriptResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'isCustomMode': ?isCustomMode,
      'isSpot': ?isSpot,
      'isXenon': ?isXenon,
      'kind': ?kind,
      'kubeEnvironmentProfile': ?kubeEnvironmentProfile?.toMap(),
      'location': ?location,
      'maximumElasticWorkerCount': ?maximumElasticWorkerCount,
      'maximumNumberOfWorkers': ?maximumNumberOfWorkers,
      'name': ?name,
      'network': ?network?.toMap(),
      'numberOfSites': ?numberOfSites,
      'numberOfWorkers': ?numberOfWorkers,
      'perSiteScaling': ?perSiteScaling,
      'planDefaultIdentity': ?planDefaultIdentity?.toMap(),
      'provisioningState': ?provisioningState,
      'rdpEnabled': ?rdpEnabled,
      'registryAdapters': ?switch (registryAdapters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RegistryAdapterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'reserved': ?reserved,
      'resourceGroup': ?resourceGroup,
      'sku': ?sku?.toMap(),
      'spotExpirationTime': ?spotExpirationTime,
      'status': ?status,
      'storageMounts': ?switch (storageMounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<StorageMountResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'subscription': ?subscription,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'targetWorkerCount': ?targetWorkerCount,
      'targetWorkerSizeId': ?targetWorkerSizeId,
      'type': ?type,
      'workerTierName': ?workerTierName,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncScalingEnabled: pulumi.decodeOptional(
        map['asyncScalingEnabled'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      elasticScaleEnabled: pulumi.decodeOptional(
        map['elasticScaleEnabled'],
        pulumi.decodeBool,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      freeOfferExpirationTime: pulumi.decodeOptional(
        map['freeOfferExpirationTime'],
        pulumi.decodeString,
      ),
      geoRegion: pulumi.decodeOptional(map['geoRegion'], pulumi.decodeString),
      hostingEnvironmentProfile: pulumi.decodeNullableObject(
        map['hostingEnvironmentProfile'],
        HostingEnvironmentProfileResponse.fromMap,
      ),
      hyperV: pulumi.decodeOptional(map['hyperV'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      installScripts: pulumi.decodeOptional(
        map['installScripts'],
        (value) =>
            pulumi.decodeObjectList(value, InstallScriptResponse.fromMap),
      ),
      isCustomMode: pulumi.decodeOptional(
        map['isCustomMode'],
        pulumi.decodeBool,
      ),
      isSpot: pulumi.decodeOptional(map['isSpot'], pulumi.decodeBool),
      isXenon: pulumi.decodeOptional(map['isXenon'], pulumi.decodeBool),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      kubeEnvironmentProfile: pulumi.decodeNullableObject(
        map['kubeEnvironmentProfile'],
        KubeEnvironmentProfileResponse.fromMap,
      ),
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
      network: pulumi.decodeNullableObject(
        map['network'],
        ServerFarmNetworkSettingsResponse.fromMap,
      ),
      numberOfSites: pulumi.decodeOptional(
        map['numberOfSites'],
        pulumi.decodeInt,
      ),
      numberOfWorkers: pulumi.decodeOptional(
        map['numberOfWorkers'],
        pulumi.decodeInt,
      ),
      perSiteScaling: pulumi.decodeOptional(
        map['perSiteScaling'],
        pulumi.decodeBool,
      ),
      planDefaultIdentity: pulumi.decodeNullableObject(
        map['planDefaultIdentity'],
        DefaultIdentityResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rdpEnabled: pulumi.decodeOptional(map['rdpEnabled'], pulumi.decodeBool),
      registryAdapters: pulumi.decodeOptional(
        map['registryAdapters'],
        (value) =>
            pulumi.decodeObjectList(value, RegistryAdapterResponse.fromMap),
      ),
      reserved: pulumi.decodeOptional(map['reserved'], pulumi.decodeBool),
      resourceGroup: pulumi.decodeOptional(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        SkuDescriptionResponse.fromMap,
      ),
      spotExpirationTime: pulumi.decodeOptional(
        map['spotExpirationTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      storageMounts: pulumi.decodeOptional(
        map['storageMounts'],
        (value) => pulumi.decodeObjectList(value, StorageMountResponse.fromMap),
      ),
      subscription: pulumi.decodeOptional(
        map['subscription'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetWorkerCount: pulumi.decodeOptional(
        map['targetWorkerCount'],
        pulumi.decodeInt,
      ),
      targetWorkerSizeId: pulumi.decodeOptional(
        map['targetWorkerSizeId'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      workerTierName: pulumi.decodeOptional(
        map['workerTierName'],
        pulumi.decodeString,
      ),
      zoneRedundant: pulumi.decodeOptional(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
