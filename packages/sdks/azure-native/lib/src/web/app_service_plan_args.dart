// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_identity.dart';
import 'extended_location.dart';
import 'hosting_environment_profile.dart';
import 'install_script.dart';
import 'kube_environment_profile.dart';
import 'managed_service_identity.dart';
import 'registry_adapter.dart';
import 'server_farm_network_settings.dart';
import 'sku_description.dart';
import 'storage_mount.dart';

/// {@template pulumi_web_app_service_plan_args_doc}
/// The set of arguments for AppServicePlan.
/// {@endtemplate}
/// {@macro pulumi_web_app_service_plan_args_doc}
class const AppServicePlanArgs({
  /// If &lt;code&gt;true&lt;/code&gt;, this App Service Plan will attempt to scale asynchronously if there are insufficient workers to scale synchronously.
  /// If &lt;code&gt;false&lt;/code&gt;, this App Service Plan will only attempt sync scaling.
  final pulumi.Input<bool?>? asyncScalingEnabled,

  /// ServerFarm supports ElasticScale. Apps in this plan will scale as if the ServerFarm was ElasticPremium sku
  final pulumi.Input<bool?>? elasticScaleEnabled,

  /// Extended Location.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The time when the server farm free offer expires.
  final pulumi.Input<String?>? freeOfferExpirationTime,

  /// Specification for the App Service Environment to use for the App Service plan.
  final pulumi.Input<HostingEnvironmentProfile?>? hostingEnvironmentProfile,

  /// If Hyper-V container app service plan &lt;code&gt;true&lt;/code&gt;, &lt;code&gt;false&lt;/code&gt; otherwise.
  final pulumi.Input<bool?>? hyperV,

  /// Managed service identity.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Install scripts associated with this App Service plan.
  final pulumi.Input<List<InstallScript>?>? installScripts,

  /// Whether this server farm is in custom mode.
  final pulumi.Input<bool?>? isCustomMode,

  /// If &lt;code&gt;true&lt;/code&gt;, this App Service Plan owns spot instances.
  final pulumi.Input<bool?>? isSpot,

  /// Obsolete: If Hyper-V container app service plan &lt;code&gt;true&lt;/code&gt;, &lt;code&gt;false&lt;/code&gt; otherwise.
  final pulumi.Input<bool?>? isXenon,

  /// Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  final pulumi.Input<String?>? kind,

  /// Specification for the Kubernetes Environment to use for the App Service plan.
  final pulumi.Input<KubeEnvironmentProfile?>? kubeEnvironmentProfile,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Maximum number of total workers allowed for this ElasticScaleEnabled App Service Plan
  final pulumi.Input<int?>? maximumElasticWorkerCount,

  /// Name of the App Service plan.
  final pulumi.Input<String?>? name,

  /// All network settings for the server farm.
  final pulumi.Input<ServerFarmNetworkSettings?>? network,

  /// If &lt;code&gt;true&lt;/code&gt;, apps assigned to this App Service plan can be scaled independently.
  /// If &lt;code&gt;false&lt;/code&gt;, apps assigned to this App Service plan will scale to all instances of the plan.
  final pulumi.Input<bool?>? perSiteScaling,

  /// Identity to use by platform for various features and integrations using managed identity.
  final pulumi.Input<DefaultIdentity?>? planDefaultIdentity,

  /// If &lt;code&gt;true&lt;/code&gt;, RDP access is enabled for this App Service plan. Only applicable for IsCustomMode ASPs.
  /// If &lt;code&gt;false&lt;/code&gt;, RDP access is disabled.
  final pulumi.Input<bool?>? rdpEnabled,

  /// Registry adapters associated with this App Service plan.
  final pulumi.Input<List<RegistryAdapter>?>? registryAdapters,

  /// If Linux app service plan &lt;code&gt;true&lt;/code&gt;, &lt;code&gt;false&lt;/code&gt; otherwise.
  final pulumi.Input<bool?>? reserved,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Description of a SKU for a scalable resource.
  final pulumi.Input<SkuDescription?>? sku,

  /// The time when the server farm expires. Valid only if it is a spot server farm.
  final pulumi.Input<String?>? spotExpirationTime,

  /// Storage mounts associated with this App Service plan.
  final pulumi.Input<List<StorageMount>?>? storageMounts,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Scaling worker count.
  final pulumi.Input<int?>? targetWorkerCount,

  /// Scaling worker size ID.
  final pulumi.Input<int?>? targetWorkerSizeId,

  /// Target worker tier assigned to the App Service plan.
  final pulumi.Input<String?>? workerTierName,

  /// If &lt;code&gt;true&lt;/code&gt;, this App Service Plan will perform availability zone balancing.
  /// If &lt;code&gt;false&lt;/code&gt;, this App Service Plan will not perform availability zone balancing.
  final pulumi.Input<bool?>? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncScalingEnabled': ?asyncScalingEnabled,
      'elasticScaleEnabled': ?elasticScaleEnabled,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'freeOfferExpirationTime': ?freeOfferExpirationTime,
      'hostingEnvironmentProfile':
          ?pulumi.Input.mapOptionalInputValue<
            HostingEnvironmentProfile,
            Map<String, dynamic>
          >(hostingEnvironmentProfile, (value) => value.toMap()),
      'hyperV': ?hyperV,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'installScripts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstallScript>,
            List<Map<String, dynamic>>
          >(
            installScripts,
            (value) =>
                pulumi.Input.encodeList<InstallScript, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'isCustomMode': ?isCustomMode,
      'isSpot': ?isSpot,
      'isXenon': ?isXenon,
      'kind': ?kind,
      'kubeEnvironmentProfile':
          ?pulumi.Input.mapOptionalInputValue<
            KubeEnvironmentProfile,
            Map<String, dynamic>
          >(kubeEnvironmentProfile, (value) => value.toMap()),
      'location': ?location,
      'maximumElasticWorkerCount': ?maximumElasticWorkerCount,
      'name': ?name,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            ServerFarmNetworkSettings,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'perSiteScaling': ?perSiteScaling,
      'planDefaultIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultIdentity,
            Map<String, dynamic>
          >(planDefaultIdentity, (value) => value.toMap()),
      'rdpEnabled': ?rdpEnabled,
      'registryAdapters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryAdapter>,
            List<Map<String, dynamic>>
          >(
            registryAdapters,
            (value) =>
                pulumi.Input.encodeList<RegistryAdapter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'reserved': ?reserved,
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            SkuDescription,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'spotExpirationTime': ?spotExpirationTime,
      'storageMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<StorageMount>,
            List<Map<String, dynamic>>
          >(
            storageMounts,
            (value) =>
                pulumi.Input.encodeList<StorageMount, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'targetWorkerCount': ?targetWorkerCount,
      'targetWorkerSizeId': ?targetWorkerSizeId,
      'workerTierName': ?workerTierName,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncScalingEnabled: pulumi.decodeOptionalInput(
        map['asyncScalingEnabled'],
        pulumi.decodeBool,
      ),
      elasticScaleEnabled: pulumi.decodeOptionalInput(
        map['elasticScaleEnabled'],
        pulumi.decodeBool,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      freeOfferExpirationTime: pulumi.decodeOptionalInput(
        map['freeOfferExpirationTime'],
        pulumi.decodeString,
      ),
      hostingEnvironmentProfile: pulumi.decodeOptionalObjectInput(
        map['hostingEnvironmentProfile'],
        HostingEnvironmentProfile.fromMap,
      ),
      hyperV: pulumi.decodeOptionalInput(map['hyperV'], pulumi.decodeBool),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      installScripts: pulumi.decodeOptionalInput(
        map['installScripts'],
        (value) => pulumi.decodeObjectList(value, InstallScript.fromMap),
      ),
      isCustomMode: pulumi.decodeOptionalInput(
        map['isCustomMode'],
        pulumi.decodeBool,
      ),
      isSpot: pulumi.decodeOptionalInput(map['isSpot'], pulumi.decodeBool),
      isXenon: pulumi.decodeOptionalInput(map['isXenon'], pulumi.decodeBool),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      kubeEnvironmentProfile: pulumi.decodeOptionalObjectInput(
        map['kubeEnvironmentProfile'],
        KubeEnvironmentProfile.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maximumElasticWorkerCount: pulumi.decodeOptionalInput(
        map['maximumElasticWorkerCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        ServerFarmNetworkSettings.fromMap,
      ),
      perSiteScaling: pulumi.decodeOptionalInput(
        map['perSiteScaling'],
        pulumi.decodeBool,
      ),
      planDefaultIdentity: pulumi.decodeOptionalObjectInput(
        map['planDefaultIdentity'],
        DefaultIdentity.fromMap,
      ),
      rdpEnabled: pulumi.decodeOptionalInput(
        map['rdpEnabled'],
        pulumi.decodeBool,
      ),
      registryAdapters: pulumi.decodeOptionalInput(
        map['registryAdapters'],
        (value) => pulumi.decodeObjectList(value, RegistryAdapter.fromMap),
      ),
      reserved: pulumi.decodeOptionalInput(map['reserved'], pulumi.decodeBool),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], SkuDescription.fromMap),
      spotExpirationTime: pulumi.decodeOptionalInput(
        map['spotExpirationTime'],
        pulumi.decodeString,
      ),
      storageMounts: pulumi.decodeOptionalInput(
        map['storageMounts'],
        (value) => pulumi.decodeObjectList(value, StorageMount.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetWorkerCount: pulumi.decodeOptionalInput(
        map['targetWorkerCount'],
        pulumi.decodeInt,
      ),
      targetWorkerSizeId: pulumi.decodeOptionalInput(
        map['targetWorkerSizeId'],
        pulumi.decodeInt,
      ),
      workerTierName: pulumi.decodeOptionalInput(
        map['workerTierName'],
        pulumi.decodeString,
      ),
      zoneRedundant: pulumi.decodeOptionalInput(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
