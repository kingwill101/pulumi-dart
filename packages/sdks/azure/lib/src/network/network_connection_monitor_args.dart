// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_connection_monitor_endpoint.dart';
import 'network_connection_monitor_test_configuration.dart';
import 'network_connection_monitor_test_group.dart';

/// {@template pulumi_network_network_connection_monitor_network_connection_monitor_args_doc}
/// The set of arguments for NetworkConnectionMonitor.
/// {@endtemplate}
/// {@macro pulumi_network_network_connection_monitor_network_connection_monitor_args_doc}
class const NetworkConnectionMonitorArgs({
  /// A `endpoint` block as defined below.
  required final pulumi.Input<List<NetworkConnectionMonitorEndpoint>> endpoints,

  /// The Azure Region where the Network Connection Monitor should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Network Connection Monitor. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Network Watcher. Changing this forces a new resource to be created.
  required final pulumi.Input<String> networkWatcherId,

  /// The description of the Network Connection Monitor.
  final pulumi.Input<String?>? notes,

  /// A list of IDs of the Log Analytics Workspace which will accept the output from the Network Connection Monitor.
  final pulumi.Input<List<String>?>? outputWorkspaceResourceIds,

  /// A mapping of tags which should be assigned to the Network Connection Monitor.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `testConfiguration` block as defined below.
  required final pulumi.Input<List<NetworkConnectionMonitorTestConfiguration>>
  testConfigurations,

  /// A `testGroup` block as defined below.
  required final pulumi.Input<List<NetworkConnectionMonitorTestGroup>>
  testGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoints':
          pulumi.Input.mapInputValue<
            List<NetworkConnectionMonitorEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkConnectionMonitorEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'networkWatcherId': networkWatcherId,
      'notes': ?notes,
      'outputWorkspaceResourceIds': ?outputWorkspaceResourceIds,
      'tags': ?tags,
      'testConfigurations':
          pulumi.Input.mapInputValue<
            List<NetworkConnectionMonitorTestConfiguration>,
            List<Map<String, dynamic>>
          >(
            testConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkConnectionMonitorTestConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'testGroups':
          pulumi.Input.mapInputValue<
            List<NetworkConnectionMonitorTestGroup>,
            List<Map<String, dynamic>>
          >(
            testGroups,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkConnectionMonitorTestGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkConnectionMonitorEndpoint.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkWatcherId: pulumi.decodeInput(
        map['networkWatcherId'],
        pulumi.decodeString,
      ),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      outputWorkspaceResourceIds: pulumi.decodeOptionalInput(
        map['outputWorkspaceResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      testConfigurations: pulumi.decodeInput(
        map['testConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkConnectionMonitorTestConfiguration.fromMap,
        ),
      ),
      testGroups: pulumi.decodeInput(
        map['testGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkConnectionMonitorTestGroup.fromMap,
        ),
      ),
    );
  }
}
