// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_pool_filter.dart';
import 'get_load_balancer_pool_load_shedding.dart';
import 'get_load_balancer_pool_notification_filter.dart';
import 'get_load_balancer_pool_origin.dart';
import 'get_load_balancer_pool_origin_steering.dart';

/// Result data returned by getLoadBalancerPool.
class const GetLoadBalancerPoolResult({
  /// Identifier.
  final String? accountId,

  /// A list of regions from which to run health checks. Null means every Cloudflare data center.
  final List<String>? checkRegions,
  final String? createdOn,

  /// A human-readable description of the pool.
  final String? description,

  /// This field shows up only if the pool is disabled. This field is set with the time the pool was disabled at.
  final String? disabledAt,

  /// Whether to enable (the default) or disable this pool. Disabled pools will not receive traffic and are excluded from health checks. Disabling a pool will cause any load balancers using it to failover to the next pool (if any).
  final bool? enabled,
  final GetLoadBalancerPoolFilter? filter,

  /// A list of health sources, ordered from highest to lowest priority, used to evaluate individual origin health and overall pool health. The load balancer uses the first source that has data and falls back to the next. Currently accepted values are null or the exact array ["regional", "global"]; any other combination is rejected. Null (the default) behaves like ["local", "global"]. ["regional", "global"] makes each region steer on its own health, falling back to the global decision when a region has no fresh data. Setting regional requires at least one region in check_regions.
  final List<String>? healthSources,

  /// The ID of this resource.
  final String? id,

  /// The latitude of the data center containing the origins used in this pool in decimal degrees. If this is set, longitude must also be set.
  final double? latitude,

  /// Configures load shedding policies and percentages for the pool.
  final GetLoadBalancerPoolLoadShedding? loadShedding,

  /// The longitude of the data center containing the origins used in this pool in decimal degrees. If this is set, latitude must also be set.
  final double? longitude,

  /// The minimum number of origins that must be healthy for this pool to serve traffic. If the number of healthy origins falls below this number, the pool will be marked unhealthy and will failover to the next available pool.
  final int? minimumOrigins,
  final String? modifiedOn,

  /// The ID of the Monitor to use for checking the health of origins within this pool.
  final String? monitor,

  /// The ID of the Monitor Group to use for checking the health of origins within this pool.
  final String? monitorGroup,

  /// A short name (tag) for the pool. Only alphanumeric characters, hyphens, and underscores are allowed.
  final String? name,

  /// List of networks where Load Balancer or Pool is enabled.
  final List<String>? networks,

  /// This field is now deprecated. It has been moved to Cloudflare's Centralized Notification service https://developers.cloudflare.com/fundamentals/notifications/. The email address to send health status notifications to. This can be an individual mailbox or a mailing list. Multiple emails can be supplied as a comma delimited list.
  final String? notificationEmail,

  /// Filter pool and origin health notifications by resource type or health status. Use null to reset.
  final GetLoadBalancerPoolNotificationFilter? notificationFilter,

  /// Configures origin steering for the pool. Controls how origins are selected for new sessions and traffic without session affinity.
  final GetLoadBalancerPoolOriginSteering? originSteering,

  /// The list of origins within this pool. Traffic directed at this pool is balanced across all currently healthy origins, provided the pool itself is healthy.
  final List<GetLoadBalancerPoolOrigin>? origins,
  final String? poolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'checkRegions': ?checkRegions,
      'createdOn': ?createdOn,
      'description': ?description,
      'disabledAt': ?disabledAt,
      'enabled': ?enabled,
      'filter': ?filter?.toMap(),
      'healthSources': ?healthSources,
      'id': ?id,
      'latitude': ?latitude,
      'loadShedding': ?loadShedding?.toMap(),
      'longitude': ?longitude,
      'minimumOrigins': ?minimumOrigins,
      'modifiedOn': ?modifiedOn,
      'monitor': ?monitor,
      'monitorGroup': ?monitorGroup,
      'name': ?name,
      'networks': ?networks,
      'notificationEmail': ?notificationEmail,
      'notificationFilter': ?notificationFilter?.toMap(),
      'originSteering': ?originSteering?.toMap(),
      'origins': ?switch (origins) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerPoolOrigin,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'poolId': ?poolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      checkRegions: pulumi.decodeOptional(
        map['checkRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disabledAt: pulumi.decodeOptional(map['disabledAt'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetLoadBalancerPoolFilter.fromMap,
      ),
      healthSources: pulumi.decodeOptional(
        map['healthSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      latitude: pulumi.decodeOptional(map['latitude'], pulumi.decodeNumber),
      loadShedding: pulumi.decodeNullableObject(
        map['loadShedding'],
        GetLoadBalancerPoolLoadShedding.fromMap,
      ),
      longitude: pulumi.decodeOptional(map['longitude'], pulumi.decodeNumber),
      minimumOrigins: pulumi.decodeOptional(
        map['minimumOrigins'],
        pulumi.decodeInt,
      ),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      monitor: pulumi.decodeOptional(map['monitor'], pulumi.decodeString),
      monitorGroup: pulumi.decodeOptional(
        map['monitorGroup'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptional(
        map['networks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notificationEmail: pulumi.decodeOptional(
        map['notificationEmail'],
        pulumi.decodeString,
      ),
      notificationFilter: pulumi.decodeNullableObject(
        map['notificationFilter'],
        GetLoadBalancerPoolNotificationFilter.fromMap,
      ),
      originSteering: pulumi.decodeNullableObject(
        map['originSteering'],
        GetLoadBalancerPoolOriginSteering.fromMap,
      ),
      origins: pulumi.decodeOptional(
        map['origins'],
        (value) =>
            pulumi.decodeObjectList(value, GetLoadBalancerPoolOrigin.fromMap),
      ),
      poolId: pulumi.decodeOptional(map['poolId'], pulumi.decodeString),
    );
  }
}
