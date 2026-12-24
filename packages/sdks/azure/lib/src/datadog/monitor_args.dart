// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_datadog_organization.dart';
import 'monitor_identity.dart';
import 'monitor_user.dart';

/// {@template pulumi_datadog_monitor_monitor_args_doc}
/// The set of arguments for Monitor.
/// {@endtemplate}
/// {@macro pulumi_datadog_monitor_monitor_args_doc}
class const MonitorArgs({
  /// A `datadogOrganization` block as defined below.
  required final pulumi.Input<MonitorDatadogOrganization> datadogOrganization,

  /// A `identity` block as defined below.
  final pulumi.Input<MonitorIdentity?>? identity,

  /// The Azure Region where the Datadog Monitor should exist. Changing this forces a new Datadog Monitor to be created.
  final pulumi.Input<String?>? location,

  /// Is monitoring enabled? Defaults to `true`.
  final pulumi.Input<bool?>? monitoringEnabled,

  /// The name of the user that will be associated with the Datadog Monitor. Changing this forces a new Datadog Monitor to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Datadog Monitor should exist. Changing this forces a new Datadog Monitor to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The name which should be used for this sku.
  required final pulumi.Input<String> skuName,

  /// A mapping of tags which should be assigned to the Datadog Monitor.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `user` block as defined below.
  required final pulumi.Input<MonitorUser> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadogOrganization':
          pulumi.Input.mapInputValue<
            MonitorDatadogOrganization,
            Map<String, dynamic>
          >(datadogOrganization, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'monitoringEnabled': ?monitoringEnabled,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'skuName': skuName,
      'tags': ?tags,
      'user': pulumi.Input.mapInputValue<MonitorUser, Map<String, dynamic>>(
        user,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadogOrganization: pulumi.decodeObjectInput(
        map['datadogOrganization'],
        MonitorDatadogOrganization.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        MonitorIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      monitoringEnabled: pulumi.decodeOptionalInput(
        map['monitoringEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      user: pulumi.decodeObjectInput(map['user'], MonitorUser.fromMap),
    );
  }
}
