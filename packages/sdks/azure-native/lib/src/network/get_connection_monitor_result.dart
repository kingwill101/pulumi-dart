// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_monitor_destination_response.dart';
import 'connection_monitor_endpoint_response.dart';
import 'connection_monitor_output_response.dart';
import 'connection_monitor_source_response.dart';
import 'connection_monitor_test_configuration_response.dart';
import 'connection_monitor_test_group_response.dart';

/// Result data returned by getConnectionMonitor.
class GetConnectionMonitorResult {
  /// Determines if the connection monitor will start automatically once created.
  final bool? autoStart;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Type of connection monitor.
  final String? connectionMonitorType;

  /// Describes the destination of connection monitor.
  final ConnectionMonitorDestinationResponse? destination;

  /// List of connection monitor endpoints.
  final List<ConnectionMonitorEndpointResponse>? endpoints;

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag;

  /// ID of the connection monitor.
  final String? id;

  /// Connection monitor location.
  final String? location;

  /// Monitoring interval in seconds.
  final int? monitoringIntervalInSeconds;

  /// The monitoring status of the connection monitor.
  final String? monitoringStatus;

  /// Name of the connection monitor.
  final String? name;

  /// Optional notes to be associated with the connection monitor.
  final String? notes;

  /// List of connection monitor outputs.
  final List<ConnectionMonitorOutputResponse>? outputs;

  /// The provisioning state of the connection monitor.
  final String? provisioningState;

  /// Describes the source of connection monitor.
  final ConnectionMonitorSourceResponse? source;

  /// The date and time when the connection monitor was started.
  final String? startTime;

  /// Connection monitor tags.
  final Map<String, String>? tags;

  /// List of connection monitor test configurations.
  final List<ConnectionMonitorTestConfigurationResponse>? testConfigurations;

  /// List of connection monitor test groups.
  final List<ConnectionMonitorTestGroupResponse>? testGroups;

  /// Connection monitor type.
  final String? type;

  /// Creates a new [GetConnectionMonitorResult].
  /// [autoStart] Determines if the connection monitor will start automatically once created.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [connectionMonitorType] Type of connection monitor.
  /// [destination] Describes the destination of connection monitor.
  /// [endpoints] List of connection monitor endpoints.
  /// [etag] A unique read-only string that changes whenever the resource is updated.
  /// [id] ID of the connection monitor.
  /// [location] Connection monitor location.
  /// [monitoringIntervalInSeconds] Monitoring interval in seconds.
  /// [monitoringStatus] The monitoring status of the connection monitor.
  /// [name] Name of the connection monitor.
  /// [notes] Optional notes to be associated with the connection monitor.
  /// [outputs] List of connection monitor outputs.
  /// [provisioningState] The provisioning state of the connection monitor.
  /// [source] Describes the source of connection monitor.
  /// [startTime] The date and time when the connection monitor was started.
  /// [tags] Connection monitor tags.
  /// [testConfigurations] List of connection monitor test configurations.
  /// [testGroups] List of connection monitor test groups.
  /// [type] Connection monitor type.
  new({
    bool? autoStart,
    this.azureApiVersion,
    this.connectionMonitorType,
    this.destination,
    this.endpoints,
    this.etag,
    this.id,
    this.location,
    int? monitoringIntervalInSeconds,
    this.monitoringStatus,
    this.name,
    this.notes,
    this.outputs,
    this.provisioningState,
    this.source,
    this.startTime,
    this.tags,
    this.testConfigurations,
    this.testGroups,
    this.type,
  }) : autoStart = autoStart ?? true,
       monitoringIntervalInSeconds = monitoringIntervalInSeconds ?? 60;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoStart': ?autoStart,
      'azureApiVersion': ?azureApiVersion,
      'connectionMonitorType': ?connectionMonitorType,
      'destination': ?destination?.toMap(),
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ConnectionMonitorEndpointResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'monitoringIntervalInSeconds': ?monitoringIntervalInSeconds,
      'monitoringStatus': ?monitoringStatus,
      'name': ?name,
      'notes': ?notes,
      'outputs': ?switch (outputs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ConnectionMonitorOutputResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'source': ?source?.toMap(),
      'startTime': ?startTime,
      'tags': ?tags,
      'testConfigurations': ?switch (testConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ConnectionMonitorTestConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'testGroups': ?switch (testGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ConnectionMonitorTestGroupResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoStart: pulumi.decodeOptional(map['autoStart'], pulumi.decodeBool),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectionMonitorType: pulumi.decodeOptional(
        map['connectionMonitorType'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeNullableObject(
        map['destination'],
        ConnectionMonitorDestinationResponse.fromMap,
      ),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionMonitorEndpointResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      monitoringIntervalInSeconds: pulumi.decodeOptional(
        map['monitoringIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      monitoringStatus: pulumi.decodeOptional(
        map['monitoringStatus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      outputs: pulumi.decodeOptional(
        map['outputs'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionMonitorOutputResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeNullableObject(
        map['source'],
        ConnectionMonitorSourceResponse.fromMap,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      testConfigurations: pulumi.decodeOptional(
        map['testConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionMonitorTestConfigurationResponse.fromMap,
        ),
      ),
      testGroups: pulumi.decodeOptional(
        map['testGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionMonitorTestGroupResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
