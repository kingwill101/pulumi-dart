// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_monitor_environment_property.dart';
import 'get_monitor_identity.dart';
import 'get_monitor_plan.dart';
import 'get_monitor_user.dart';

/// Result data returned by getMonitor.
class const GetMonitorResult({
  final List<GetMonitorEnvironmentProperty>? environmentProperties,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The kind of managed identity assigned to this resource.  A `identity` block as defined below.
  final List<GetMonitorIdentity>? identities,

  /// The Azure Region where the Dynatrace monitor should exist.
  final String? location,

  /// Flag specifying the Marketplace Subscription Status of the resource. If payment is not made in time, the resource will go in Suspended state.
  final String? marketplaceSubscription,

  /// Flag specifying if the resource monitoring is enabled or disabled.
  final bool? monitoringEnabled,
  final String? name,

  /// Plan id as published by Dynatrace.
  final List<GetMonitorPlan>? plans,
  final String? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// User's information. A `user` block as defined below.
  final List<GetMonitorUser>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentProperties': ?switch (environmentProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMonitorEnvironmentProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMonitorIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'marketplaceSubscription': ?marketplaceSubscription,
      'monitoringEnabled': ?monitoringEnabled,
      'name': ?name,
      'plans': ?switch (plans) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMonitorPlan, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'users': ?switch (users) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMonitorUser, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentProperties: pulumi.decodeOptional(
        map['environmentProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMonitorEnvironmentProperty.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetMonitorIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      marketplaceSubscription: pulumi.decodeOptional(
        map['marketplaceSubscription'],
        pulumi.decodeString,
      ),
      monitoringEnabled: pulumi.decodeOptional(
        map['monitoringEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      plans: pulumi.decodeOptional(
        map['plans'],
        (value) => pulumi.decodeObjectList(value, GetMonitorPlan.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      users: pulumi.decodeOptional(
        map['users'],
        (value) => pulumi.decodeObjectList(value, GetMonitorUser.fromMap),
      ),
    );
  }
}
