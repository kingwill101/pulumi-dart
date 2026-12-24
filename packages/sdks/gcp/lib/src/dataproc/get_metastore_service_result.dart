// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_metastore_service_encryption_config.dart';
import 'get_metastore_service_hive_metastore_config.dart';
import 'get_metastore_service_maintenance_window.dart';
import 'get_metastore_service_metadata_integration.dart';
import 'get_metastore_service_network_config.dart';
import 'get_metastore_service_scaling_config.dart';
import 'get_metastore_service_scheduled_backup.dart';
import 'get_metastore_service_telemetry_config.dart';

/// Result data returned by getMetastoreService.
class const GetMetastoreServiceResult({
  final String? artifactGcsUri,
  final String? createTime,
  final String? databaseType,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final Map<String, String>? effectiveLabels,
  final List<GetMetastoreServiceEncryptionConfig>? encryptionConfigs,
  final String? endpointUri,
  final List<GetMetastoreServiceHiveMetastoreConfig>? hiveMetastoreConfigs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? location,
  final List<GetMetastoreServiceMaintenanceWindow>? maintenanceWindows,
  final List<GetMetastoreServiceMetadataIntegration>? metadataIntegrations,
  final String? name,
  final String? network,
  final List<GetMetastoreServiceNetworkConfig>? networkConfigs,
  final int? port,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? releaseChannel,
  final List<GetMetastoreServiceScalingConfig>? scalingConfigs,
  final List<GetMetastoreServiceScheduledBackup>? scheduledBackups,
  final String? serviceId,
  final String? state,
  final String? stateMessage,
  final Map<String, String>? tags,
  final List<GetMetastoreServiceTelemetryConfig>? telemetryConfigs,
  final String? tier,
  final String? uid,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactGcsUri': ?artifactGcsUri,
      'createTime': ?createTime,
      'databaseType': ?databaseType,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'effectiveLabels': ?effectiveLabels,
      'encryptionConfigs': ?switch (encryptionConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMetastoreServiceEncryptionConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'endpointUri': ?endpointUri,
      'hiveMetastoreConfigs': ?switch (hiveMetastoreConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMetastoreServiceHiveMetastoreConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'labels': ?labels,
      'location': ?location,
      'maintenanceWindows': ?switch (maintenanceWindows) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMetastoreServiceMaintenanceWindow,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'metadataIntegrations': ?switch (metadataIntegrations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMetastoreServiceMetadataIntegration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'network': ?network,
      'networkConfigs': ?switch (networkConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMetastoreServiceNetworkConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'port': ?port,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'releaseChannel': ?releaseChannel,
      'scalingConfigs': ?switch (scalingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMetastoreServiceScalingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scheduledBackups': ?switch (scheduledBackups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMetastoreServiceScheduledBackup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceId': ?serviceId,
      'state': ?state,
      'stateMessage': ?stateMessage,
      'tags': ?tags,
      'telemetryConfigs': ?switch (telemetryConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMetastoreServiceTelemetryConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tier': ?tier,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactGcsUri: pulumi.decodeOptional(
        map['artifactGcsUri'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      databaseType: pulumi.decodeOptional(
        map['databaseType'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      encryptionConfigs: pulumi.decodeOptional(
        map['encryptionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceEncryptionConfig.fromMap,
        ),
      ),
      endpointUri: pulumi.decodeOptional(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      hiveMetastoreConfigs: pulumi.decodeOptional(
        map['hiveMetastoreConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceHiveMetastoreConfig.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceWindows: pulumi.decodeOptional(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceMaintenanceWindow.fromMap,
        ),
      ),
      metadataIntegrations: pulumi.decodeOptional(
        map['metadataIntegrations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceMetadataIntegration.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      networkConfigs: pulumi.decodeOptional(
        map['networkConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceNetworkConfig.fromMap,
        ),
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      releaseChannel: pulumi.decodeOptional(
        map['releaseChannel'],
        pulumi.decodeString,
      ),
      scalingConfigs: pulumi.decodeOptional(
        map['scalingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceScalingConfig.fromMap,
        ),
      ),
      scheduledBackups: pulumi.decodeOptional(
        map['scheduledBackups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceScheduledBackup.fromMap,
        ),
      ),
      serviceId: pulumi.decodeOptional(map['serviceId'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeOptional(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      telemetryConfigs: pulumi.decodeOptional(
        map['telemetryConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceTelemetryConfig.fromMap,
        ),
      ),
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
