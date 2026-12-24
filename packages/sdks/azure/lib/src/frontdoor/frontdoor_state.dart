// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_backend_pool.dart';
import 'frontdoor_backend_pool_health_probe.dart';
import 'frontdoor_backend_pool_load_balancing.dart';
import 'frontdoor_backend_pool_setting.dart';
import 'frontdoor_explicit_resource_order.dart';
import 'frontdoor_frontend_endpoint.dart';
import 'frontdoor_routing_rule.dart';

/// Input properties used for looking up and filtering Frontdoor resources.
class const FrontdoorState({
  /// A `backendPoolHealthProbe` block as defined below.
  final pulumi.Input<List<FrontdoorBackendPoolHealthProbe>?>?
  backendPoolHealthProbes,

  /// A map/dictionary of Backend Pool Health Probe Names (key) to the Backend Pool Health Probe ID (value)
  final pulumi.Input<Map<String, String>?>? backendPoolHealthProbesMap,

  /// A map/dictionary of Backend Pool Load Balancing Setting Names (key) to the Backend Pool Load Balancing Setting ID (value)
  final pulumi.Input<Map<String, String>?>? backendPoolLoadBalancingSettingsMap,

  /// A `backendPoolLoadBalancing` block as defined below.
  final pulumi.Input<List<FrontdoorBackendPoolLoadBalancing>?>?
  backendPoolLoadBalancings,

  /// A `backendPoolSettings` block as defined below.
  final pulumi.Input<List<FrontdoorBackendPoolSetting>?>? backendPoolSettings,

  /// A `backendPool` block as defined below.
  ///
  /// &gt; Azure by default allows specifying up to 50 Backend Pools - but this quota can be increased via Microsoft Support.
  final pulumi.Input<List<FrontdoorBackendPool>?>? backendPools,

  /// A map/dictionary of Backend Pool Names (key) to the Backend Pool ID (value)
  final pulumi.Input<Map<String, String>?>? backendPoolsMap,

  /// The host that each frontendEndpoint must CNAME to.
  final pulumi.Input<String?>? cname,
  final pulumi.Input<List<FrontdoorExplicitResourceOrder>?>?
  explicitResourceOrders,

  /// A friendly name for the Front Door service.
  final pulumi.Input<String?>? friendlyName,

  /// A `frontendEndpoint` block as defined below.
  final pulumi.Input<List<FrontdoorFrontendEndpoint>?>? frontendEndpoints,

  /// A map/dictionary of Frontend Endpoint Names (key) to the Frontend Endpoint ID (value)
  final pulumi.Input<Map<String, String>?>? frontendEndpointsMap,

  /// The unique ID of the Front Door which is embedded into the incoming headers `X-Azure-FDID` attribute and maybe used to filter traffic sent by the Front Door to your backend.
  final pulumi.Input<String?>? headerFrontdoorId,

  /// Should the Front Door Load Balancer be Enabled? Defaults to `true`.
  final pulumi.Input<bool?>? loadBalancerEnabled,

  /// Specifies the name of the Front Door service. Must be globally unique. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group in which the Front Door service should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `routingRule` block as defined below.
  final pulumi.Input<List<FrontdoorRoutingRule>?>? routingRules,

  /// A map/dictionary of Routing Rule Names (key) to the Routing Rule ID (value)
  final pulumi.Input<Map<String, String>?>? routingRulesMap,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPoolHealthProbes':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBackendPoolHealthProbe>,
            List<Map<String, dynamic>>
          >(
            backendPoolHealthProbes,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBackendPoolHealthProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backendPoolHealthProbesMap': ?backendPoolHealthProbesMap,
      'backendPoolLoadBalancingSettingsMap':
          ?backendPoolLoadBalancingSettingsMap,
      'backendPoolLoadBalancings':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBackendPoolLoadBalancing>,
            List<Map<String, dynamic>>
          >(
            backendPoolLoadBalancings,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBackendPoolLoadBalancing,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backendPoolSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBackendPoolSetting>,
            List<Map<String, dynamic>>
          >(
            backendPoolSettings,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBackendPoolSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backendPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorBackendPool>,
            List<Map<String, dynamic>>
          >(
            backendPools,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBackendPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backendPoolsMap': ?backendPoolsMap,
      'cname': ?cname,
      'explicitResourceOrders':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorExplicitResourceOrder>,
            List<Map<String, dynamic>>
          >(
            explicitResourceOrders,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorExplicitResourceOrder,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'friendlyName': ?friendlyName,
      'frontendEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorFrontendEndpoint>,
            List<Map<String, dynamic>>
          >(
            frontendEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorFrontendEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'frontendEndpointsMap': ?frontendEndpointsMap,
      'headerFrontdoorId': ?headerFrontdoorId,
      'loadBalancerEnabled': ?loadBalancerEnabled,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'routingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorRoutingRule>,
            List<Map<String, dynamic>>
          >(
            routingRules,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorRoutingRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routingRulesMap': ?routingRulesMap,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPoolHealthProbes: pulumi.decodeOptionalInput(
        map['backendPoolHealthProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBackendPoolHealthProbe.fromMap,
        ),
      ),
      backendPoolHealthProbesMap: pulumi.decodeOptionalInput(
        map['backendPoolHealthProbesMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      backendPoolLoadBalancingSettingsMap: pulumi.decodeOptionalInput(
        map['backendPoolLoadBalancingSettingsMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      backendPoolLoadBalancings: pulumi.decodeOptionalInput(
        map['backendPoolLoadBalancings'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBackendPoolLoadBalancing.fromMap,
        ),
      ),
      backendPoolSettings: pulumi.decodeOptionalInput(
        map['backendPoolSettings'],
        (value) =>
            pulumi.decodeObjectList(value, FrontdoorBackendPoolSetting.fromMap),
      ),
      backendPools: pulumi.decodeOptionalInput(
        map['backendPools'],
        (value) => pulumi.decodeObjectList(value, FrontdoorBackendPool.fromMap),
      ),
      backendPoolsMap: pulumi.decodeOptionalInput(
        map['backendPoolsMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      cname: pulumi.decodeOptionalInput(map['cname'], pulumi.decodeString),
      explicitResourceOrders: pulumi.decodeOptionalInput(
        map['explicitResourceOrders'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorExplicitResourceOrder.fromMap,
        ),
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      frontendEndpoints: pulumi.decodeOptionalInput(
        map['frontendEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, FrontdoorFrontendEndpoint.fromMap),
      ),
      frontendEndpointsMap: pulumi.decodeOptionalInput(
        map['frontendEndpointsMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      headerFrontdoorId: pulumi.decodeOptionalInput(
        map['headerFrontdoorId'],
        pulumi.decodeString,
      ),
      loadBalancerEnabled: pulumi.decodeOptionalInput(
        map['loadBalancerEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routingRules: pulumi.decodeOptionalInput(
        map['routingRules'],
        (value) => pulumi.decodeObjectList(value, FrontdoorRoutingRule.fromMap),
      ),
      routingRulesMap: pulumi.decodeOptionalInput(
        map['routingRulesMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
