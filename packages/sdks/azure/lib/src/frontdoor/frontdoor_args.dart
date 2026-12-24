// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_backend_pool.dart';
import 'frontdoor_backend_pool_health_probe.dart';
import 'frontdoor_backend_pool_load_balancing.dart';
import 'frontdoor_backend_pool_setting.dart';
import 'frontdoor_frontend_endpoint.dart';
import 'frontdoor_routing_rule.dart';

/// {@template pulumi_frontdoor_frontdoor_frontdoor_args_doc}
/// The set of arguments for Frontdoor.
/// {@endtemplate}
/// {@macro pulumi_frontdoor_frontdoor_frontdoor_args_doc}
class const FrontdoorArgs({
  /// A `backendPoolHealthProbe` block as defined below.
  required final pulumi.Input<List<FrontdoorBackendPoolHealthProbe>>
  backendPoolHealthProbes,

  /// A `backendPoolLoadBalancing` block as defined below.
  required final pulumi.Input<List<FrontdoorBackendPoolLoadBalancing>>
  backendPoolLoadBalancings,

  /// A `backendPoolSettings` block as defined below.
  final pulumi.Input<List<FrontdoorBackendPoolSetting>?>? backendPoolSettings,

  /// A `backendPool` block as defined below.
  ///
  /// &gt; Azure by default allows specifying up to 50 Backend Pools - but this quota can be increased via Microsoft Support.
  required final pulumi.Input<List<FrontdoorBackendPool>> backendPools,

  /// A friendly name for the Front Door service.
  final pulumi.Input<String?>? friendlyName,

  /// A `frontendEndpoint` block as defined below.
  required final pulumi.Input<List<FrontdoorFrontendEndpoint>>
  frontendEndpoints,

  /// Should the Front Door Load Balancer be Enabled? Defaults to `true`.
  final pulumi.Input<bool?>? loadBalancerEnabled,

  /// Specifies the name of the Front Door service. Must be globally unique. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group in which the Front Door service should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `routingRule` block as defined below.
  required final pulumi.Input<List<FrontdoorRoutingRule>> routingRules,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPoolHealthProbes':
          pulumi.Input.mapInputValue<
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
      'backendPoolLoadBalancings':
          pulumi.Input.mapInputValue<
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
          pulumi.Input.mapInputValue<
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
      'friendlyName': ?friendlyName,
      'frontendEndpoints':
          pulumi.Input.mapInputValue<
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
      'loadBalancerEnabled': ?loadBalancerEnabled,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'routingRules':
          pulumi.Input.mapInputValue<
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
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPoolHealthProbes: pulumi.decodeInput(
        map['backendPoolHealthProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorBackendPoolHealthProbe.fromMap,
        ),
      ),
      backendPoolLoadBalancings: pulumi.decodeInput(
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
      backendPools: pulumi.decodeInput(
        map['backendPools'],
        (value) => pulumi.decodeObjectList(value, FrontdoorBackendPool.fromMap),
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      frontendEndpoints: pulumi.decodeInput(
        map['frontendEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, FrontdoorFrontendEndpoint.fromMap),
      ),
      loadBalancerEnabled: pulumi.decodeOptionalInput(
        map['loadBalancerEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routingRules: pulumi.decodeInput(
        map['routingRules'],
        (value) => pulumi.decodeObjectList(value, FrontdoorRoutingRule.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
