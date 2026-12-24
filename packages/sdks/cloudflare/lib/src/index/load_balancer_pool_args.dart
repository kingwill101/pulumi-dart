// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_pool_load_shedding.dart';
import 'load_balancer_pool_notification_filter.dart';
import 'load_balancer_pool_origin.dart';
import 'load_balancer_pool_origin_steering.dart';

/// {@template pulumi_index_load_balancer_pool_load_balancer_pool_args_doc}
/// The set of arguments for LoadBalancerPool.
/// {@endtemplate}
/// {@macro pulumi_index_load_balancer_pool_load_balancer_pool_args_doc}
class const LoadBalancerPoolArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// A list of regions from which to run health checks. Null means every Cloudflare data center.
  final pulumi.Input<List<String>?>? checkRegions,

  /// A human-readable description of the pool.
  final pulumi.Input<String?>? description,

  /// Whether to enable (the default) or disable this pool. Disabled pools will not receive traffic and are excluded from health checks. Disabling a pool will cause any load balancers using it to failover to the next pool (if any).
  final pulumi.Input<bool?>? enabled,

  /// A list of health sources, ordered from highest to lowest priority, used to evaluate individual origin health and overall pool health. The load balancer uses the first source that has data and falls back to the next. Currently accepted values are null or the exact array ["regional", "global"]; any other combination is rejected. Null (the default) behaves like ["local", "global"]. ["regional", "global"] makes each region steer on its own health, falling back to the global decision when a region has no fresh data. Setting regional requires at least one region in check_regions.
  final pulumi.Input<List<String>?>? healthSources,

  /// The latitude of the data center containing the origins used in this pool in decimal degrees. If this is set, longitude must also be set.
  final pulumi.Input<double?>? latitude,

  /// Configures load shedding policies and percentages for the pool.
  final pulumi.Input<LoadBalancerPoolLoadShedding?>? loadShedding,

  /// The longitude of the data center containing the origins used in this pool in decimal degrees. If this is set, latitude must also be set.
  final pulumi.Input<double?>? longitude,

  /// The minimum number of origins that must be healthy for this pool to serve traffic. If the number of healthy origins falls below this number, the pool will be marked unhealthy and will failover to the next available pool.
  final pulumi.Input<int?>? minimumOrigins,

  /// The ID of the Monitor to use for checking the health of origins within this pool.
  final pulumi.Input<String?>? monitor,

  /// The ID of the Monitor Group to use for checking the health of origins within this pool.
  final pulumi.Input<String?>? monitorGroup,

  /// A short name (tag) for the pool. Only alphanumeric characters, hyphens, and underscores are allowed.
  required final pulumi.Input<String> name,

  /// This field is now deprecated. It has been moved to Cloudflare's Centralized Notification service https://developers.cloudflare.com/fundamentals/notifications/. The email address to send health status notifications to. This can be an individual mailbox or a mailing list. Multiple emails can be supplied as a comma delimited list.
  final pulumi.Input<String?>? notificationEmail,

  /// Filter pool and origin health notifications by resource type or health status. Use null to reset.
  final pulumi.Input<LoadBalancerPoolNotificationFilter?>? notificationFilter,

  /// Configures origin steering for the pool. Controls how origins are selected for new sessions and traffic without session affinity.
  final pulumi.Input<LoadBalancerPoolOriginSteering?>? originSteering,

  /// The list of origins within this pool. Traffic directed at this pool is balanced across all currently healthy origins, provided the pool itself is healthy.
  required final pulumi.Input<List<LoadBalancerPoolOrigin>> origins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'checkRegions': ?checkRegions,
      'description': ?description,
      'enabled': ?enabled,
      'healthSources': ?healthSources,
      'latitude': ?latitude,
      'loadShedding':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerPoolLoadShedding,
            Map<String, dynamic>
          >(loadShedding, (value) => value.toMap()),
      'longitude': ?longitude,
      'minimumOrigins': ?minimumOrigins,
      'monitor': ?monitor,
      'monitorGroup': ?monitorGroup,
      'name': name,
      'notificationEmail': ?notificationEmail,
      'notificationFilter':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerPoolNotificationFilter,
            Map<String, dynamic>
          >(notificationFilter, (value) => value.toMap()),
      'originSteering':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerPoolOriginSteering,
            Map<String, dynamic>
          >(originSteering, (value) => value.toMap()),
      'origins':
          pulumi.Input.mapInputValue<
            List<LoadBalancerPoolOrigin>,
            List<Map<String, dynamic>>
          >(
            origins,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerPoolOrigin,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      checkRegions: pulumi.decodeOptionalInput(
        map['checkRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      healthSources: pulumi.decodeOptionalInput(
        map['healthSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      latitude: pulumi.decodeOptionalInput(
        map['latitude'],
        pulumi.decodeNumber,
      ),
      loadShedding: pulumi.decodeOptionalObjectInput(
        map['loadShedding'],
        LoadBalancerPoolLoadShedding.fromMap,
      ),
      longitude: pulumi.decodeOptionalInput(
        map['longitude'],
        pulumi.decodeNumber,
      ),
      minimumOrigins: pulumi.decodeOptionalInput(
        map['minimumOrigins'],
        pulumi.decodeInt,
      ),
      monitor: pulumi.decodeOptionalInput(map['monitor'], pulumi.decodeString),
      monitorGroup: pulumi.decodeOptionalInput(
        map['monitorGroup'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      notificationEmail: pulumi.decodeOptionalInput(
        map['notificationEmail'],
        pulumi.decodeString,
      ),
      notificationFilter: pulumi.decodeOptionalObjectInput(
        map['notificationFilter'],
        LoadBalancerPoolNotificationFilter.fromMap,
      ),
      originSteering: pulumi.decodeOptionalObjectInput(
        map['originSteering'],
        LoadBalancerPoolOriginSteering.fromMap,
      ),
      origins: pulumi.decodeInput(
        map['origins'],
        (value) =>
            pulumi.decodeObjectList(value, LoadBalancerPoolOrigin.fromMap),
      ),
    );
  }
}
