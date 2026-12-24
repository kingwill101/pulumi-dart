// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_probe_parameters.dart';
import 'load_balancing_settings_parameters.dart';
import 'origin_authentication_properties.dart';

/// {@template pulumi_cdn_afdorigin_group_args_doc}
/// The set of arguments for AFDOriginGroup.
/// {@endtemplate}
/// {@macro pulumi_cdn_afdorigin_group_args_doc}
class const AFDOriginGroupArgs({
  /// Authentication settings for origin in origin group.
  final pulumi.Input<OriginAuthenticationProperties?>? authentication,

  /// Health probe settings to the origin that is used to determine the health of the origin.
  final pulumi.Input<HealthProbeParameters?>? healthProbeSettings,

  /// Load balancing settings for a backend pool
  final pulumi.Input<LoadBalancingSettingsParameters?>? loadBalancingSettings,

  /// Name of the origin group which is unique within the endpoint.
  final pulumi.Input<String?>? originGroupName,

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Whether to allow session affinity on this host. Valid options are 'Enabled' or 'Disabled'
  final pulumi.Input<dynamic>? sessionAffinityState,

  /// Time in minutes to shift the traffic to the endpoint gradually when an unhealthy endpoint comes healthy or a new endpoint is added. Default is 10 mins. This property is currently not supported.
  final pulumi.Input<int?>?
  trafficRestorationTimeToHealedOrNewEndpointsInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            OriginAuthenticationProperties,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'healthProbeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            HealthProbeParameters,
            Map<String, dynamic>
          >(healthProbeSettings, (value) => value.toMap()),
      'loadBalancingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancingSettingsParameters,
            Map<String, dynamic>
          >(loadBalancingSettings, (value) => value.toMap()),
      'originGroupName': ?originGroupName,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'sessionAffinityState': ?sessionAffinityState,
      'trafficRestorationTimeToHealedOrNewEndpointsInMinutes':
          ?trafficRestorationTimeToHealedOrNewEndpointsInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        OriginAuthenticationProperties.fromMap,
      ),
      healthProbeSettings: pulumi.decodeOptionalObjectInput(
        map['healthProbeSettings'],
        HealthProbeParameters.fromMap,
      ),
      loadBalancingSettings: pulumi.decodeOptionalObjectInput(
        map['loadBalancingSettings'],
        LoadBalancingSettingsParameters.fromMap,
      ),
      originGroupName: pulumi.decodeOptionalInput(
        map['originGroupName'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sessionAffinityState: pulumi.decodeOptionalInput(
        map['sessionAffinityState'],
        (value) => value,
      ),
      trafficRestorationTimeToHealedOrNewEndpointsInMinutes: pulumi
          .decodeOptionalInput(
            map['trafficRestorationTimeToHealedOrNewEndpointsInMinutes'],
            pulumi.decodeInt,
          ),
    );
  }
}
