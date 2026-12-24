// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_environment_property.dart';
import 'monitor_identity.dart';
import 'monitor_plan.dart';
import 'monitor_user.dart';

/// {@template pulumi_dynatrace_monitor_monitor_args_doc}
/// The set of arguments for Monitor.
/// {@endtemplate}
/// {@macro pulumi_dynatrace_monitor_monitor_args_doc}
class const MonitorArgs({
  /// Properties of the Dynatrace environment. An `environmentProperties` block as defined below.
  final pulumi.Input<List<MonitorEnvironmentProperty>?>? environmentProperties,

  /// The kind of managed identity assigned to this resource. A `identity` block as defined below.
  required final pulumi.Input<MonitorIdentity> identity,

  /// The Azure Region where the Dynatrace monitor should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Flag specifying the Marketplace Subscription Status of the resource. If payment is not made in time, the resource will go in Suspended state. Possible values are `Active` and `Suspended`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> marketplaceSubscription,

  /// Flag specifying if the resource monitoring is enabled or disabled. Default is `true`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? monitoringEnabled,

  /// Name of the Dynatrace monitor. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Billing plan information. A `plan` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<MonitorPlan> plan,

  /// The name of the Resource Group where the Dynatrace monitor should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// User's information. A `user` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<MonitorUser> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<MonitorEnvironmentProperty>,
            List<Map<String, dynamic>>
          >(
            environmentProperties,
            (value) =>
                pulumi.Input.encodeList<
                  MonitorEnvironmentProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity':
          pulumi.Input.mapInputValue<MonitorIdentity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'marketplaceSubscription': marketplaceSubscription,
      'monitoringEnabled': ?monitoringEnabled,
      'name': ?name,
      'plan': pulumi.Input.mapInputValue<MonitorPlan, Map<String, dynamic>>(
        plan,
        (value) => value.toMap(),
      ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'user': pulumi.Input.mapInputValue<MonitorUser, Map<String, dynamic>>(
        user,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentProperties: pulumi.decodeOptionalInput(
        map['environmentProperties'],
        (value) =>
            pulumi.decodeObjectList(value, MonitorEnvironmentProperty.fromMap),
      ),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        MonitorIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      marketplaceSubscription: pulumi.decodeInput(
        map['marketplaceSubscription'],
        pulumi.decodeString,
      ),
      monitoringEnabled: pulumi.decodeOptionalInput(
        map['monitoringEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      plan: pulumi.decodeObjectInput(map['plan'], MonitorPlan.fromMap),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      user: pulumi.decodeObjectInput(map['user'], MonitorUser.fromMap),
    );
  }
}
