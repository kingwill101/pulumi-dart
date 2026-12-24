// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_origin_group_health_probe.dart';
import 'frontdoor_origin_group_load_balancing.dart';

/// {@template pulumi_cdn_frontdoor_origin_group_frontdoor_origin_group_args_doc}
/// The set of arguments for FrontdoorOriginGroup.
/// {@endtemplate}
/// {@macro pulumi_cdn_frontdoor_origin_group_frontdoor_origin_group_args_doc}
class const FrontdoorOriginGroupArgs({
  /// The ID of the Front Door Profile within which this Front Door Origin Group should exist. Changing this forces a new Front Door Origin Group to be created.
  required final pulumi.Input<String> cdnFrontdoorProfileId,

  /// A `healthProbe` block as defined below.
  final pulumi.Input<FrontdoorOriginGroupHealthProbe?>? healthProbe,

  /// A `loadBalancing` block as defined below.
  required final pulumi.Input<FrontdoorOriginGroupLoadBalancing> loadBalancing,

  /// The name which should be used for this Front Door Origin Group. Changing this forces a new Front Door Origin Group to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the amount of time which should elapse before shifting traffic to another endpoint when a healthy endpoint becomes unhealthy or a new endpoint is added. Possible values are between `0` and `50` minutes (inclusive). Default is `10` minutes.
  ///
  /// &gt; **Note:** This property is currently not used, but will be in the near future.
  final pulumi.Input<int?>? restoreTrafficTimeToHealedOrNewEndpointInMinutes,

  /// Specifies whether session affinity should be enabled on this host. Defaults to `true`.
  final pulumi.Input<bool?>? sessionAffinityEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': cdnFrontdoorProfileId,
      'healthProbe':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorOriginGroupHealthProbe,
            Map<String, dynamic>
          >(healthProbe, (value) => value.toMap()),
      'loadBalancing':
          pulumi.Input.mapInputValue<
            FrontdoorOriginGroupLoadBalancing,
            Map<String, dynamic>
          >(loadBalancing, (value) => value.toMap()),
      'name': ?name,
      'restoreTrafficTimeToHealedOrNewEndpointInMinutes':
          ?restoreTrafficTimeToHealedOrNewEndpointInMinutes,
      'sessionAffinityEnabled': ?sessionAffinityEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorProfileId: pulumi.decodeInput(
        map['cdnFrontdoorProfileId'],
        pulumi.decodeString,
      ),
      healthProbe: pulumi.decodeOptionalObjectInput(
        map['healthProbe'],
        FrontdoorOriginGroupHealthProbe.fromMap,
      ),
      loadBalancing: pulumi.decodeObjectInput(
        map['loadBalancing'],
        FrontdoorOriginGroupLoadBalancing.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      restoreTrafficTimeToHealedOrNewEndpointInMinutes: pulumi
          .decodeOptionalInput(
            map['restoreTrafficTimeToHealedOrNewEndpointInMinutes'],
            pulumi.decodeInt,
          ),
      sessionAffinityEnabled: pulumi.decodeOptionalInput(
        map['sessionAffinityEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
