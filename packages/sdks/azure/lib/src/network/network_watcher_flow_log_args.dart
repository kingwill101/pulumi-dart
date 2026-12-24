// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_watcher_flow_log_retention_policy.dart';
import 'network_watcher_flow_log_traffic_analytics.dart';

/// {@template pulumi_network_network_watcher_flow_log_network_watcher_flow_log_args_doc}
/// The set of arguments for NetworkWatcherFlowLog.
/// {@endtemplate}
/// {@macro pulumi_network_network_watcher_flow_log_network_watcher_flow_log_args_doc}
class const NetworkWatcherFlowLogArgs({
  /// Should Network Flow Logging be Enabled?
  required final pulumi.Input<bool> enabled,

  /// The location where the Network Watcher Flow Log resides. Changing this forces a new resource to be created. Defaults to the `location` of the Network Watcher.
  final pulumi.Input<String?>? location,

  /// The name of the Network Watcher Flow Log. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? networkSecurityGroupId,

  /// The name of the Network Watcher. Changing this forces a new resource to be created.
  required final pulumi.Input<String> networkWatcherName,

  /// The name of the resource group in which the Network Watcher was deployed. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `retentionPolicy` block as documented below.
  required final pulumi.Input<NetworkWatcherFlowLogRetentionPolicy>
  retentionPolicy,

  /// The ID of the Storage Account where flow logs are stored.
  required final pulumi.Input<String> storageAccountId,

  /// A mapping of tags which should be assigned to the Network Watcher Flow Log.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Resource for which to enable flow logs for.
  ///
  /// &gt; **Note:** As of July 30, 2025, it is no longer possible to create new flow logs for Network Security Groups.
  final pulumi.Input<String?>? targetResourceId,

  /// A `trafficAnalytics` block as documented below.
  final pulumi.Input<NetworkWatcherFlowLogTrafficAnalytics?>? trafficAnalytics,

  /// The version (revision) of the flow log. Possible values are `1` and `2`. Defaults to `1`.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'location': ?location,
      'name': ?name,
      'networkSecurityGroupId': ?networkSecurityGroupId,
      'networkWatcherName': networkWatcherName,
      'resourceGroupName': resourceGroupName,
      'retentionPolicy':
          pulumi.Input.mapInputValue<
            NetworkWatcherFlowLogRetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'storageAccountId': storageAccountId,
      'tags': ?tags,
      'targetResourceId': ?targetResourceId,
      'trafficAnalytics':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkWatcherFlowLogTrafficAnalytics,
            Map<String, dynamic>
          >(trafficAnalytics, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkSecurityGroupId: pulumi.decodeOptionalInput(
        map['networkSecurityGroupId'],
        pulumi.decodeString,
      ),
      networkWatcherName: pulumi.decodeInput(
        map['networkWatcherName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionPolicy: pulumi.decodeObjectInput(
        map['retentionPolicy'],
        NetworkWatcherFlowLogRetentionPolicy.fromMap,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceId: pulumi.decodeOptionalInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      trafficAnalytics: pulumi.decodeOptionalObjectInput(
        map['trafficAnalytics'],
        NetworkWatcherFlowLogTrafficAnalytics.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
