// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_client_connection_config.dart';
import 'get_instance_connection_pool_config.dart';
import 'get_instance_machine_config.dart';
import 'get_instance_network_config.dart';
import 'get_instance_observability_config.dart';
import 'get_instance_psc_instance_config.dart';
import 'get_instance_query_insights_config.dart';
import 'get_instance_read_pool_config.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  final String? activationPolicy,
  final Map<String, String>? annotations,
  final String? availabilityType,
  final List<GetInstanceClientConnectionConfig>? clientConnectionConfigs,
  final String? cluster,
  final String? clusterId,
  final List<GetInstanceConnectionPoolConfig>? connectionPoolConfigs,
  final String? createTime,
  final Map<String, String>? databaseFlags,
  final String? deletionPolicy,
  final String? displayName,
  final Map<String, String>? effectiveAnnotations,
  final Map<String, String>? effectiveLabels,
  final String? gceZone,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,
  final String? instanceType,
  final String? ipAddress,
  final Map<String, String>? labels,
  final String? location,
  final List<GetInstanceMachineConfig>? machineConfigs,
  final String? name,
  final List<GetInstanceNetworkConfig>? networkConfigs,
  final List<GetInstanceObservabilityConfig>? observabilityConfigs,
  final List<String>? outboundPublicIpAddresses,
  final String? project,
  final List<GetInstancePscInstanceConfig>? pscInstanceConfigs,
  final String? publicIpAddress,
  final Map<String, String>? pulumiLabels,
  final List<GetInstanceQueryInsightsConfig>? queryInsightsConfigs,
  final List<GetInstanceReadPoolConfig>? readPoolConfigs,
  final bool? reconciling,
  final String? state,
  final String? uid,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationPolicy': ?activationPolicy,
      'annotations': ?annotations,
      'availabilityType': ?availabilityType,
      'clientConnectionConfigs': ?switch (clientConnectionConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceClientConnectionConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cluster': ?cluster,
      'clusterId': ?clusterId,
      'connectionPoolConfigs': ?switch (connectionPoolConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceConnectionPoolConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'databaseFlags': ?databaseFlags,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'gceZone': ?gceZone,
      'id': ?id,
      'instanceId': ?instanceId,
      'instanceType': ?instanceType,
      'ipAddress': ?ipAddress,
      'labels': ?labels,
      'location': ?location,
      'machineConfigs': ?switch (machineConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceMachineConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'networkConfigs': ?switch (networkConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceNetworkConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'observabilityConfigs': ?switch (observabilityConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceObservabilityConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'outboundPublicIpAddresses': ?outboundPublicIpAddresses,
      'project': ?project,
      'pscInstanceConfigs': ?switch (pscInstanceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstancePscInstanceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'publicIpAddress': ?publicIpAddress,
      'pulumiLabels': ?pulumiLabels,
      'queryInsightsConfigs': ?switch (queryInsightsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceQueryInsightsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'readPoolConfigs': ?switch (readPoolConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceReadPoolConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'reconciling': ?reconciling,
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationPolicy: pulumi.decodeOptional(
        map['activationPolicy'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      availabilityType: pulumi.decodeOptional(
        map['availabilityType'],
        pulumi.decodeString,
      ),
      clientConnectionConfigs: pulumi.decodeOptional(
        map['clientConnectionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceClientConnectionConfig.fromMap,
        ),
      ),
      cluster: pulumi.decodeOptional(map['cluster'], pulumi.decodeString),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      connectionPoolConfigs: pulumi.decodeOptional(
        map['connectionPoolConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceConnectionPoolConfig.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      databaseFlags: pulumi.decodeOptional(
        map['databaseFlags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveAnnotations: pulumi.decodeOptional(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      gceZone: pulumi.decodeOptional(map['gceZone'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      machineConfigs: pulumi.decodeOptional(
        map['machineConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceMachineConfig.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfigs: pulumi.decodeOptional(
        map['networkConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceNetworkConfig.fromMap),
      ),
      observabilityConfigs: pulumi.decodeOptional(
        map['observabilityConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceObservabilityConfig.fromMap,
        ),
      ),
      outboundPublicIpAddresses: pulumi.decodeOptional(
        map['outboundPublicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pscInstanceConfigs: pulumi.decodeOptional(
        map['pscInstanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstancePscInstanceConfig.fromMap,
        ),
      ),
      publicIpAddress: pulumi.decodeOptional(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      queryInsightsConfigs: pulumi.decodeOptional(
        map['queryInsightsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceQueryInsightsConfig.fromMap,
        ),
      ),
      readPoolConfigs: pulumi.decodeOptional(
        map['readPoolConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceReadPoolConfig.fromMap),
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
