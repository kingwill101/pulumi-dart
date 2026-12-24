// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_pools_result_load_shedding.dart';
import 'get_load_balancer_pools_result_notification_filter.dart';
import 'get_load_balancer_pools_result_origin.dart';
import 'get_load_balancer_pools_result_origin_steering.dart';

class const GetLoadBalancerPoolsResult({
  /// A list of regions from which to run health checks. Null means every Cloudflare data center.
  required final pulumi.Input<List<String>> checkRegions,
  required final pulumi.Input<String> createdOn,

  /// A human-readable description of the pool.
  required final pulumi.Input<String> description,

  /// This field shows up only if the pool is disabled. This field is set with the time the pool was disabled at.
  required final pulumi.Input<String> disabledAt,

  /// Whether to enable (the default) or disable this pool. Disabled pools will not receive traffic and are excluded from health checks. Disabling a pool will cause any load balancers using it to failover to the next pool (if any).
  required final pulumi.Input<bool> enabled,

  /// A list of health sources, ordered from highest to lowest priority, used to evaluate individual origin health and overall pool health. The load balancer uses the first source that has data and falls back to the next. Currently accepted values are null or the exact array ["regional", "global"]; any other combination is rejected. Null (the default) behaves like ["local", "global"]. ["regional", "global"] makes each region steer on its own health, falling back to the global decision when a region has no fresh data. Setting regional requires at least one region in check_regions.
  required final pulumi.Input<List<String>> healthSources,
  required final pulumi.Input<String> id,

  /// The latitude of the data center containing the origins used in this pool in decimal degrees. If this is set, longitude must also be set.
  required final pulumi.Input<double> latitude,

  /// Configures load shedding policies and percentages for the pool.
  required final pulumi.Input<GetLoadBalancerPoolsResultLoadShedding>
  loadShedding,

  /// The longitude of the data center containing the origins used in this pool in decimal degrees. If this is set, latitude must also be set.
  required final pulumi.Input<double> longitude,

  /// The minimum number of origins that must be healthy for this pool to serve traffic. If the number of healthy origins falls below this number, the pool will be marked unhealthy and will failover to the next available pool.
  required final pulumi.Input<int> minimumOrigins,
  required final pulumi.Input<String> modifiedOn,

  /// The ID of the Monitor to use for checking the health of origins within this pool.
  required final pulumi.Input<String> monitor,

  /// The ID of the Monitor Group to use for checking the health of origins within this pool.
  required final pulumi.Input<String> monitorGroup,

  /// A short name (tag) for the pool. Only alphanumeric characters, hyphens, and underscores are allowed.
  required final pulumi.Input<String> name,

  /// List of networks where Load Balancer or Pool is enabled.
  required final pulumi.Input<List<String>> networks,

  /// This field is now deprecated. It has been moved to Cloudflare's Centralized Notification service https://developers.cloudflare.com/fundamentals/notifications/. The email address to send health status notifications to. This can be an individual mailbox or a mailing list. Multiple emails can be supplied as a comma delimited list.
  required final pulumi.Input<String> notificationEmail,

  /// Filter pool and origin health notifications by resource type or health status. Use null to reset.
  required final pulumi.Input<GetLoadBalancerPoolsResultNotificationFilter>
  notificationFilter,

  /// Configures origin steering for the pool. Controls how origins are selected for new sessions and traffic without session affinity.
  required final pulumi.Input<GetLoadBalancerPoolsResultOriginSteering>
  originSteering,

  /// The list of origins within this pool. Traffic directed at this pool is balanced across all currently healthy origins, provided the pool itself is healthy.
  required final pulumi.Input<List<GetLoadBalancerPoolsResultOrigin>> origins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkRegions': checkRegions,
      'createdOn': createdOn,
      'description': description,
      'disabledAt': disabledAt,
      'enabled': enabled,
      'healthSources': healthSources,
      'id': id,
      'latitude': latitude,
      'loadShedding':
          pulumi.Input.mapInputValue<
            GetLoadBalancerPoolsResultLoadShedding,
            Map<String, dynamic>
          >(loadShedding, (value) => value.toMap()),
      'longitude': longitude,
      'minimumOrigins': minimumOrigins,
      'modifiedOn': modifiedOn,
      'monitor': monitor,
      'monitorGroup': monitorGroup,
      'name': name,
      'networks': networks,
      'notificationEmail': notificationEmail,
      'notificationFilter':
          pulumi.Input.mapInputValue<
            GetLoadBalancerPoolsResultNotificationFilter,
            Map<String, dynamic>
          >(notificationFilter, (value) => value.toMap()),
      'originSteering':
          pulumi.Input.mapInputValue<
            GetLoadBalancerPoolsResultOriginSteering,
            Map<String, dynamic>
          >(originSteering, (value) => value.toMap()),
      'origins':
          pulumi.Input.mapInputValue<
            List<GetLoadBalancerPoolsResultOrigin>,
            List<Map<String, dynamic>>
          >(
            origins,
            (value) =>
                pulumi.Input.encodeList<
                  GetLoadBalancerPoolsResultOrigin,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkRegions: pulumi.decodeInput(
        map['checkRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disabledAt: pulumi.decodeInput(map['disabledAt'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      healthSources: pulumi.decodeInput(
        map['healthSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      latitude: pulumi.decodeInput(map['latitude'], pulumi.decodeNumber),
      loadShedding: pulumi.decodeObjectInput(
        map['loadShedding'],
        GetLoadBalancerPoolsResultLoadShedding.fromMap,
      ),
      longitude: pulumi.decodeInput(map['longitude'], pulumi.decodeNumber),
      minimumOrigins: pulumi.decodeInput(
        map['minimumOrigins'],
        pulumi.decodeInt,
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      monitor: pulumi.decodeInput(map['monitor'], pulumi.decodeString),
      monitorGroup: pulumi.decodeInput(
        map['monitorGroup'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networks: pulumi.decodeInput(
        map['networks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notificationEmail: pulumi.decodeInput(
        map['notificationEmail'],
        pulumi.decodeString,
      ),
      notificationFilter: pulumi.decodeObjectInput(
        map['notificationFilter'],
        GetLoadBalancerPoolsResultNotificationFilter.fromMap,
      ),
      originSteering: pulumi.decodeObjectInput(
        map['originSteering'],
        GetLoadBalancerPoolsResultOriginSteering.fromMap,
      ),
      origins: pulumi.decodeInput(
        map['origins'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancerPoolsResultOrigin.fromMap,
        ),
      ),
    );
  }
}
