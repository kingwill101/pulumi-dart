// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_service_config_server_git_setting.dart';
import 'spring_cloud_service_container_registry.dart';
import 'spring_cloud_service_default_build_service.dart';
import 'spring_cloud_service_marketplace.dart';
import 'spring_cloud_service_network.dart';
import 'spring_cloud_service_required_network_traffic_rule.dart';
import 'spring_cloud_service_trace.dart';

/// Input properties used for looking up and filtering SpringCloudService resources.
class const SpringCloudServiceState({
  /// Specifies the size for this Spring Cloud Service's default build agent pool. Possible values are `S1`, `S2`, `S3`, `S4` and `S5`. This field is applicable only for Spring Cloud Service with enterprise tier.
  final pulumi.Input<String?>? buildAgentPoolSize,

  /// A `configServerGitSetting` block as defined below. This field is applicable only for Spring Cloud Service with basic and standard tier.
  final pulumi.Input<SpringCloudServiceConfigServerGitSetting?>?
  configServerGitSetting,

  /// One or more `containerRegistry` block as defined below. This field is applicable only for Spring Cloud Service with enterprise tier.
  final pulumi.Input<List<SpringCloudServiceContainerRegistry>?>?
  containerRegistries,

  /// A `defaultBuildService` block as defined below. This field is applicable only for Spring Cloud Service with enterprise tier.
  final pulumi.Input<SpringCloudServiceDefaultBuildService?>?
  defaultBuildService,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Should the log stream in vnet injection instance could be accessed from Internet?
  final pulumi.Input<bool?>? logStreamPublicEndpointEnabled,

  /// The resource Id of the Managed Environment that the Spring Apps instance builds on. Can only be specified when `skuTier` is set to `StandardGen2`.
  final pulumi.Input<String?>? managedEnvironmentId,

  /// A `marketplace` block as defined below. Can only be specified when `sku` is set to `E0`.
  final pulumi.Input<SpringCloudServiceMarketplace?>? marketplace,

  /// Specifies the name of the Spring Cloud Service resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `network` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<SpringCloudServiceNetwork?>? network,

  /// A list of the outbound Public IP Addresses used by this Spring Cloud Service.
  final pulumi.Input<List<String>?>? outboundPublicIpAddresses,

  /// A list of `requiredNetworkTrafficRules` blocks as defined below.
  final pulumi.Input<List<SpringCloudServiceRequiredNetworkTrafficRule>?>?
  requiredNetworkTrafficRules,

  /// Specifies The name of the resource group in which to create the Spring Cloud Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Whether enable the default Service Registry. This field is applicable only for Spring Cloud Service with enterprise tier.
  final pulumi.Input<bool?>? serviceRegistryEnabled,

  /// The ID of the Spring Cloud Service Registry.
  final pulumi.Input<String?>? serviceRegistryId,

  /// Specifies the SKU Name for this Spring Cloud Service. Possible values are `B0`, `S0` and `E0`. Defaults to `S0`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? skuName,

  /// Specifies the SKU Tier for this Spring Cloud Service. Possible values are `Basic`, `Enterprise`, `Standard` and `StandardGen2`. The attribute is automatically computed from API response except when `managedEnvironmentId` is defined. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? skuTier,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `trace` block as defined below.
  final pulumi.Input<SpringCloudServiceTrace?>? trace,

  /// Whether zone redundancy is enabled for this Spring Cloud Service. Defaults to `false`.
  final pulumi.Input<bool?>? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildAgentPoolSize': ?buildAgentPoolSize,
      'configServerGitSetting':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudServiceConfigServerGitSetting,
            Map<String, dynamic>
          >(configServerGitSetting, (value) => value.toMap()),
      'containerRegistries':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpringCloudServiceContainerRegistry>,
            List<Map<String, dynamic>>
          >(
            containerRegistries,
            (value) =>
                pulumi.Input.encodeList<
                  SpringCloudServiceContainerRegistry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultBuildService':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudServiceDefaultBuildService,
            Map<String, dynamic>
          >(defaultBuildService, (value) => value.toMap()),
      'location': ?location,
      'logStreamPublicEndpointEnabled': ?logStreamPublicEndpointEnabled,
      'managedEnvironmentId': ?managedEnvironmentId,
      'marketplace':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudServiceMarketplace,
            Map<String, dynamic>
          >(marketplace, (value) => value.toMap()),
      'name': ?name,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudServiceNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'outboundPublicIpAddresses': ?outboundPublicIpAddresses,
      'requiredNetworkTrafficRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpringCloudServiceRequiredNetworkTrafficRule>,
            List<Map<String, dynamic>>
          >(
            requiredNetworkTrafficRules,
            (value) =>
                pulumi.Input.encodeList<
                  SpringCloudServiceRequiredNetworkTrafficRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': ?resourceGroupName,
      'serviceRegistryEnabled': ?serviceRegistryEnabled,
      'serviceRegistryId': ?serviceRegistryId,
      'skuName': ?skuName,
      'skuTier': ?skuTier,
      'tags': ?tags,
      'trace':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudServiceTrace,
            Map<String, dynamic>
          >(trace, (value) => value.toMap()),
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildAgentPoolSize: pulumi.decodeOptionalInput(
        map['buildAgentPoolSize'],
        pulumi.decodeString,
      ),
      configServerGitSetting: pulumi.decodeOptionalObjectInput(
        map['configServerGitSetting'],
        SpringCloudServiceConfigServerGitSetting.fromMap,
      ),
      containerRegistries: pulumi.decodeOptionalInput(
        map['containerRegistries'],
        (value) => pulumi.decodeObjectList(
          value,
          SpringCloudServiceContainerRegistry.fromMap,
        ),
      ),
      defaultBuildService: pulumi.decodeOptionalObjectInput(
        map['defaultBuildService'],
        SpringCloudServiceDefaultBuildService.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logStreamPublicEndpointEnabled: pulumi.decodeOptionalInput(
        map['logStreamPublicEndpointEnabled'],
        pulumi.decodeBool,
      ),
      managedEnvironmentId: pulumi.decodeOptionalInput(
        map['managedEnvironmentId'],
        pulumi.decodeString,
      ),
      marketplace: pulumi.decodeOptionalObjectInput(
        map['marketplace'],
        SpringCloudServiceMarketplace.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        SpringCloudServiceNetwork.fromMap,
      ),
      outboundPublicIpAddresses: pulumi.decodeOptionalInput(
        map['outboundPublicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requiredNetworkTrafficRules: pulumi.decodeOptionalInput(
        map['requiredNetworkTrafficRules'],
        (value) => pulumi.decodeObjectList(
          value,
          SpringCloudServiceRequiredNetworkTrafficRule.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceRegistryEnabled: pulumi.decodeOptionalInput(
        map['serviceRegistryEnabled'],
        pulumi.decodeBool,
      ),
      serviceRegistryId: pulumi.decodeOptionalInput(
        map['serviceRegistryId'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      skuTier: pulumi.decodeOptionalInput(map['skuTier'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trace: pulumi.decodeOptionalObjectInput(
        map['trace'],
        SpringCloudServiceTrace.fromMap,
      ),
      zoneRedundant: pulumi.decodeOptionalInput(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
