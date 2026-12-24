// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_pool_response.dart';
import 'backend_pools_settings_response.dart';
import 'frontend_endpoint_response.dart';
import 'health_probe_settings_model_response.dart';
import 'load_balancing_settings_model_response.dart';
import 'routing_rule_response.dart';
import 'rules_engine_response.dart';

/// Result data returned by getFrontDoor.
class const GetFrontDoorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Backend pools available to routing rules.
  final List<BackendPoolResponse>? backendPools,

  /// Settings for all backendPools
  final BackendPoolsSettingsResponse? backendPoolsSettings,

  /// The host that each frontendEndpoint must CNAME to.
  final String? cname,

  /// Operational status of the Front Door load balancer. Permitted values are 'Enabled' or 'Disabled'
  final String? enabledState,

  /// Key-Value pair representing additional properties for frontdoor.
  final Map<String, String>? extendedProperties,

  /// A friendly name for the frontDoor
  final String? friendlyName,

  /// The Id of the frontdoor.
  final String? frontdoorId,

  /// Frontend endpoints available to routing rules.
  final List<FrontendEndpointResponse>? frontendEndpoints,

  /// Health probe settings associated with this Front Door instance.
  final List<HealthProbeSettingsModelResponse>? healthProbeSettings,

  /// Resource ID.
  final String? id,

  /// Load balancing settings associated with this Front Door instance.
  final List<LoadBalancingSettingsModelResponse>? loadBalancingSettings,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Provisioning state of the Front Door.
  final String? provisioningState,

  /// Resource status of the Front Door.
  final String? resourceState,

  /// Routing rules associated with this Front Door.
  final List<RoutingRuleResponse>? routingRules,

  /// Rules Engine Configurations available to routing rules.
  final List<RulesEngineResponse>? rulesEngines,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'backendPools': ?switch (backendPools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<BackendPoolResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'backendPoolsSettings': ?backendPoolsSettings?.toMap(),
      'cname': ?cname,
      'enabledState': ?enabledState,
      'extendedProperties': ?extendedProperties,
      'friendlyName': ?friendlyName,
      'frontdoorId': ?frontdoorId,
      'frontendEndpoints': ?switch (frontendEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            FrontendEndpointResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'healthProbeSettings': ?switch (healthProbeSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            HealthProbeSettingsModelResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'loadBalancingSettings': ?switch (loadBalancingSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            LoadBalancingSettingsModelResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceState': ?resourceState,
      'routingRules': ?switch (routingRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RoutingRuleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'rulesEngines': ?switch (rulesEngines) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RulesEngineResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      backendPools: pulumi.decodeOptional(
        map['backendPools'],
        (value) => pulumi.decodeObjectList(value, BackendPoolResponse.fromMap),
      ),
      backendPoolsSettings: pulumi.decodeNullableObject(
        map['backendPoolsSettings'],
        BackendPoolsSettingsResponse.fromMap,
      ),
      cname: pulumi.decodeOptional(map['cname'], pulumi.decodeString),
      enabledState: pulumi.decodeOptional(
        map['enabledState'],
        pulumi.decodeString,
      ),
      extendedProperties: pulumi.decodeOptional(
        map['extendedProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      frontdoorId: pulumi.decodeOptional(
        map['frontdoorId'],
        pulumi.decodeString,
      ),
      frontendEndpoints: pulumi.decodeOptional(
        map['frontendEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, FrontendEndpointResponse.fromMap),
      ),
      healthProbeSettings: pulumi.decodeOptional(
        map['healthProbeSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          HealthProbeSettingsModelResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loadBalancingSettings: pulumi.decodeOptional(
        map['loadBalancingSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancingSettingsModelResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceState: pulumi.decodeOptional(
        map['resourceState'],
        pulumi.decodeString,
      ),
      routingRules: pulumi.decodeOptional(
        map['routingRules'],
        (value) => pulumi.decodeObjectList(value, RoutingRuleResponse.fromMap),
      ),
      rulesEngines: pulumi.decodeOptional(
        map['rulesEngines'],
        (value) => pulumi.decodeObjectList(value, RulesEngineResponse.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
