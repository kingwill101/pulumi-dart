// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_pool.dart';
import 'backend_pools_settings.dart';
import 'frontend_endpoint.dart';
import 'health_probe_settings_model.dart';
import 'load_balancing_settings_model.dart';
import 'routing_rule.dart';

/// {@template pulumi_frontdoor_front_door_args_doc}
/// The set of arguments for FrontDoor.
/// {@endtemplate}
/// {@macro pulumi_frontdoor_front_door_args_doc}
class const FrontDoorArgs({
  /// Backend pools available to routing rules.
  final pulumi.Input<List<BackendPool>?>? backendPools,

  /// Settings for all backendPools
  final pulumi.Input<BackendPoolsSettings?>? backendPoolsSettings,

  /// Operational status of the Front Door load balancer. Permitted values are 'Enabled' or 'Disabled'
  final pulumi.Input<dynamic>? enabledState,

  /// A friendly name for the frontDoor
  final pulumi.Input<String?>? friendlyName,

  /// Name of the Front Door which is globally unique.
  final pulumi.Input<String?>? frontDoorName,

  /// Frontend endpoints available to routing rules.
  final pulumi.Input<List<FrontendEndpoint>?>? frontendEndpoints,

  /// Health probe settings associated with this Front Door instance.
  final pulumi.Input<List<HealthProbeSettingsModel>?>? healthProbeSettings,

  /// Load balancing settings associated with this Front Door instance.
  final pulumi.Input<List<LoadBalancingSettingsModel>?>? loadBalancingSettings,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Routing rules associated with this Front Door.
  final pulumi.Input<List<RoutingRule>?>? routingRules,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendPool>,
            List<Map<String, dynamic>>
          >(
            backendPools,
            (value) =>
                pulumi.Input.encodeList<BackendPool, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'backendPoolsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BackendPoolsSettings,
            Map<String, dynamic>
          >(backendPoolsSettings, (value) => value.toMap()),
      'enabledState': ?enabledState,
      'friendlyName': ?friendlyName,
      'frontDoorName': ?frontDoorName,
      'frontendEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontendEndpoint>,
            List<Map<String, dynamic>>
          >(
            frontendEndpoints,
            (value) =>
                pulumi.Input.encodeList<FrontendEndpoint, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'healthProbeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<HealthProbeSettingsModel>,
            List<Map<String, dynamic>>
          >(
            healthProbeSettings,
            (value) =>
                pulumi.Input.encodeList<
                  HealthProbeSettingsModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancingSettingsModel>,
            List<Map<String, dynamic>>
          >(
            loadBalancingSettings,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancingSettingsModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'routingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoutingRule>,
            List<Map<String, dynamic>>
          >(
            routingRules,
            (value) =>
                pulumi.Input.encodeList<RoutingRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPools: pulumi.decodeOptionalInput(
        map['backendPools'],
        (value) => pulumi.decodeObjectList(value, BackendPool.fromMap),
      ),
      backendPoolsSettings: pulumi.decodeOptionalObjectInput(
        map['backendPoolsSettings'],
        BackendPoolsSettings.fromMap,
      ),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        (value) => value,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      frontDoorName: pulumi.decodeOptionalInput(
        map['frontDoorName'],
        pulumi.decodeString,
      ),
      frontendEndpoints: pulumi.decodeOptionalInput(
        map['frontendEndpoints'],
        (value) => pulumi.decodeObjectList(value, FrontendEndpoint.fromMap),
      ),
      healthProbeSettings: pulumi.decodeOptionalInput(
        map['healthProbeSettings'],
        (value) =>
            pulumi.decodeObjectList(value, HealthProbeSettingsModel.fromMap),
      ),
      loadBalancingSettings: pulumi.decodeOptionalInput(
        map['loadBalancingSettings'],
        (value) =>
            pulumi.decodeObjectList(value, LoadBalancingSettingsModel.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routingRules: pulumi.decodeOptionalInput(
        map['routingRules'],
        (value) => pulumi.decodeObjectList(value, RoutingRule.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
