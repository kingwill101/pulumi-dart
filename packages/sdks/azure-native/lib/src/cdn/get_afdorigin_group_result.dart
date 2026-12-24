// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_probe_parameters_response.dart';
import 'load_balancing_settings_parameters_response.dart';
import 'origin_authentication_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAFDOriginGroup.
class const GetAFDOriginGroupResult({
  /// Authentication settings for origin in origin group.
  final OriginAuthenticationPropertiesResponse? authentication,

  /// The Azure API version of the resource.
  final String? azureApiVersion,
  final String? deploymentStatus,

  /// Health probe settings to the origin that is used to determine the health of the origin.
  final HealthProbeParametersResponse? healthProbeSettings,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Load balancing settings for a backend pool
  final LoadBalancingSettingsParametersResponse? loadBalancingSettings,

  /// The name of the resource
  final String? name,

  /// The name of the profile which holds the origin group.
  final String? profileName,

  /// Provisioning status
  final String? provisioningState,

  /// Whether to allow session affinity on this host. Valid options are 'Enabled' or 'Disabled'
  final String? sessionAffinityState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Time in minutes to shift the traffic to the endpoint gradually when an unhealthy endpoint comes healthy or a new endpoint is added. Default is 10 mins. This property is currently not supported.
  final int? trafficRestorationTimeToHealedOrNewEndpointsInMinutes,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': ?authentication?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'deploymentStatus': ?deploymentStatus,
      'healthProbeSettings': ?healthProbeSettings?.toMap(),
      'id': ?id,
      'loadBalancingSettings': ?loadBalancingSettings?.toMap(),
      'name': ?name,
      'profileName': ?profileName,
      'provisioningState': ?provisioningState,
      'sessionAffinityState': ?sessionAffinityState,
      'systemData': ?systemData?.toMap(),
      'trafficRestorationTimeToHealedOrNewEndpointsInMinutes':
          ?trafficRestorationTimeToHealedOrNewEndpointsInMinutes,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeNullableObject(
        map['authentication'],
        OriginAuthenticationPropertiesResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deploymentStatus: pulumi.decodeOptional(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      healthProbeSettings: pulumi.decodeNullableObject(
        map['healthProbeSettings'],
        HealthProbeParametersResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loadBalancingSettings: pulumi.decodeNullableObject(
        map['loadBalancingSettings'],
        LoadBalancingSettingsParametersResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      profileName: pulumi.decodeOptional(
        map['profileName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sessionAffinityState: pulumi.decodeOptional(
        map['sessionAffinityState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      trafficRestorationTimeToHealedOrNewEndpointsInMinutes: pulumi
          .decodeOptional(
            map['trafficRestorationTimeToHealedOrNewEndpointsInMinutes'],
            pulumi.decodeInt,
          ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
