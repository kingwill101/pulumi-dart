// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_config_response.dart';
import 'hive_metastore_config_response.dart';
import 'maintenance_window_response.dart';
import 'metadata_integration_response.dart';
import 'metadata_management_activity_response.dart';
import 'network_config_response.dart';
import 'scaling_config_response.dart';
import 'telemetry_config_response.dart';

/// A managed metastore service that serves metadata queries.
class const ServiceResponse({
  /// A Cloud Storage URI (starting with gs://) that specifies where artifacts related to the metastore service are stored.
  required final pulumi.Input<String> artifactGcsUri,

  /// The time when the metastore service was created.
  required final pulumi.Input<String> createTime,

  /// Immutable. The database type that the Metastore service stores its data.
  required final pulumi.Input<String> databaseType,

  /// Immutable. Information used to configure the Dataproc Metastore service to encrypt customer data at rest. Cannot be updated.
  required final pulumi.Input<EncryptionConfigResponse> encryptionConfig,

  /// The URI of the endpoint used to access the metastore service.
  required final pulumi.Input<String> endpointUri,

  /// Configuration information specific to running Hive metastore software as the metastore service.
  required final pulumi.Input<HiveMetastoreConfigResponse> hiveMetastoreConfig,

  /// User-defined labels for the metastore service.
  required final pulumi.Input<Map<String, String>> labels,

  /// The one hour maintenance window of the metastore service. This specifies when the service can be restarted for maintenance purposes in UTC time. Maintenance window is not needed for services with the SPANNER database type.
  required final pulumi.Input<MaintenanceWindowResponse> maintenanceWindow,

  /// Optional. The setting that defines how metastore metadata should be integrated with external services and systems.
  required final pulumi.Input<MetadataIntegrationResponse> metadataIntegration,

  /// The metadata management activities of the metastore service.
  required final pulumi.Input<MetadataManagementActivityResponse>
  metadataManagementActivity,

  /// Immutable. The relative resource name of the metastore service, in the following format:projects/{project_number}/locations/{location_id}/services/{service_id}.
  required final pulumi.Input<String> name,

  /// Immutable. The relative resource name of the VPC network on which the instance can be accessed. It is specified in the following form:projects/{project_number}/global/networks/{network_id}.
  required final pulumi.Input<String> network,

  /// The configuration specifying the network settings for the Dataproc Metastore service.
  required final pulumi.Input<NetworkConfigResponse> networkConfig,

  /// The TCP port at which the metastore service is reached. Default: 9083.
  required final pulumi.Input<int> port,

  /// Immutable. The release channel of the service. If unspecified, defaults to STABLE.
  required final pulumi.Input<String> releaseChannel,

  /// Scaling configuration of the metastore service.
  required final pulumi.Input<ScalingConfigResponse> scalingConfig,

  /// The current state of the metastore service.
  required final pulumi.Input<String> state,

  /// Additional information about the current state of the metastore service, if available.
  required final pulumi.Input<String> stateMessage,

  /// The configuration specifying telemetry settings for the Dataproc Metastore service. If unspecified defaults to JSON.
  required final pulumi.Input<TelemetryConfigResponse> telemetryConfig,

  /// The tier of the service.
  required final pulumi.Input<String> tier,

  /// The globally unique resource identifier of the metastore service.
  required final pulumi.Input<String> uid,

  /// The time when the metastore service was last updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactGcsUri': artifactGcsUri,
      'createTime': createTime,
      'databaseType': databaseType,
      'encryptionConfig':
          pulumi.Input.mapInputValue<
            EncryptionConfigResponse,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'endpointUri': endpointUri,
      'hiveMetastoreConfig':
          pulumi.Input.mapInputValue<
            HiveMetastoreConfigResponse,
            Map<String, dynamic>
          >(hiveMetastoreConfig, (value) => value.toMap()),
      'labels': labels,
      'maintenanceWindow':
          pulumi.Input.mapInputValue<
            MaintenanceWindowResponse,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'metadataIntegration':
          pulumi.Input.mapInputValue<
            MetadataIntegrationResponse,
            Map<String, dynamic>
          >(metadataIntegration, (value) => value.toMap()),
      'metadataManagementActivity':
          pulumi.Input.mapInputValue<
            MetadataManagementActivityResponse,
            Map<String, dynamic>
          >(metadataManagementActivity, (value) => value.toMap()),
      'name': name,
      'network': network,
      'networkConfig':
          pulumi.Input.mapInputValue<
            NetworkConfigResponse,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'port': port,
      'releaseChannel': releaseChannel,
      'scalingConfig':
          pulumi.Input.mapInputValue<
            ScalingConfigResponse,
            Map<String, dynamic>
          >(scalingConfig, (value) => value.toMap()),
      'state': state,
      'stateMessage': stateMessage,
      'telemetryConfig':
          pulumi.Input.mapInputValue<
            TelemetryConfigResponse,
            Map<String, dynamic>
          >(telemetryConfig, (value) => value.toMap()),
      'tier': tier,
      'uid': uid,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactGcsUri: pulumi.decodeInput(
        map['artifactGcsUri'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      databaseType: pulumi.decodeInput(
        map['databaseType'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeObjectInput(
        map['encryptionConfig'],
        EncryptionConfigResponse.fromMap,
      ),
      endpointUri: pulumi.decodeInput(map['endpointUri'], pulumi.decodeString),
      hiveMetastoreConfig: pulumi.decodeObjectInput(
        map['hiveMetastoreConfig'],
        HiveMetastoreConfigResponse.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maintenanceWindow: pulumi.decodeObjectInput(
        map['maintenanceWindow'],
        MaintenanceWindowResponse.fromMap,
      ),
      metadataIntegration: pulumi.decodeObjectInput(
        map['metadataIntegration'],
        MetadataIntegrationResponse.fromMap,
      ),
      metadataManagementActivity: pulumi.decodeObjectInput(
        map['metadataManagementActivity'],
        MetadataManagementActivityResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      networkConfig: pulumi.decodeObjectInput(
        map['networkConfig'],
        NetworkConfigResponse.fromMap,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      releaseChannel: pulumi.decodeInput(
        map['releaseChannel'],
        pulumi.decodeString,
      ),
      scalingConfig: pulumi.decodeObjectInput(
        map['scalingConfig'],
        ScalingConfigResponse.fromMap,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      telemetryConfig: pulumi.decodeObjectInput(
        map['telemetryConfig'],
        TelemetryConfigResponse.fromMap,
      ),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
