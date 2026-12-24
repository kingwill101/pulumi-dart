// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_config_response_metastore_v1alpha.dart';
import 'hive_metastore_config_response_metastore_v1alpha.dart';
import 'maintenance_window_response_metastore_v1alpha.dart';
import 'metadata_integration_response_metastore_v1alpha.dart';
import 'metadata_management_activity_response_metastore_v1alpha.dart';
import 'network_config_response_metastore_v1alpha.dart';
import 'scaling_config_response_metastore_v1alpha.dart';
import 'telemetry_config_response_metastore_v1alpha.dart';

/// A managed metastore service that serves metadata queries.
class const ServiceResponseMetastoreV1alpha({
  /// A Cloud Storage URI (starting with gs://) that specifies where artifacts related to the metastore service are stored.
  required final pulumi.Input<String> artifactGcsUri,

  /// The time when the metastore service was created.
  required final pulumi.Input<String> createTime,

  /// Immutable. The database type that the Metastore service stores its data.
  required final pulumi.Input<String> databaseType,

  /// Immutable. Information used to configure the Dataproc Metastore service to encrypt customer data at rest. Cannot be updated.
  required final pulumi.Input<EncryptionConfigResponseMetastoreV1alpha>
  encryptionConfig,

  /// The URI of the endpoint used to access the metastore service.
  required final pulumi.Input<String> endpointUri,

  /// Configuration information specific to running Hive metastore software as the metastore service.
  required final pulumi.Input<HiveMetastoreConfigResponseMetastoreV1alpha>
  hiveMetastoreConfig,

  /// User-defined labels for the metastore service.
  required final pulumi.Input<Map<String, String>> labels,

  /// The one hour maintenance window of the metastore service. This specifies when the service can be restarted for maintenance purposes in UTC time. Maintenance window is not needed for services with the SPANNER database type.
  required final pulumi.Input<MaintenanceWindowResponseMetastoreV1alpha>
  maintenanceWindow,

  /// Optional. The setting that defines how metastore metadata should be integrated with external services and systems.
  required final pulumi.Input<MetadataIntegrationResponseMetastoreV1alpha>
  metadataIntegration,

  /// The metadata management activities of the metastore service.
  required final pulumi.Input<
    MetadataManagementActivityResponseMetastoreV1alpha
  >
  metadataManagementActivity,

  /// Immutable. The relative resource name of the metastore service, in the following format:projects/{project_number}/locations/{location_id}/services/{service_id}.
  required final pulumi.Input<String> name,

  /// Immutable. The relative resource name of the VPC network on which the instance can be accessed. It is specified in the following form:projects/{project_number}/global/networks/{network_id}.
  required final pulumi.Input<String> network,

  /// The configuration specifying the network settings for the Dataproc Metastore service.
  required final pulumi.Input<NetworkConfigResponseMetastoreV1alpha>
  networkConfig,

  /// The TCP port at which the metastore service is reached. Default: 9083.
  required final pulumi.Input<int> port,

  /// Immutable. The release channel of the service. If unspecified, defaults to STABLE.
  required final pulumi.Input<String> releaseChannel,

  /// Scaling configuration of the metastore service.
  required final pulumi.Input<ScalingConfigResponseMetastoreV1alpha>
  scalingConfig,

  /// The current state of the metastore service.
  required final pulumi.Input<String> state,

  /// Additional information about the current state of the metastore service, if available.
  required final pulumi.Input<String> stateMessage,

  /// The configuration specifying telemetry settings for the Dataproc Metastore service. If unspecified defaults to JSON.
  required final pulumi.Input<TelemetryConfigResponseMetastoreV1alpha>
  telemetryConfig,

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
            EncryptionConfigResponseMetastoreV1alpha,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'endpointUri': endpointUri,
      'hiveMetastoreConfig':
          pulumi.Input.mapInputValue<
            HiveMetastoreConfigResponseMetastoreV1alpha,
            Map<String, dynamic>
          >(hiveMetastoreConfig, (value) => value.toMap()),
      'labels': labels,
      'maintenanceWindow':
          pulumi.Input.mapInputValue<
            MaintenanceWindowResponseMetastoreV1alpha,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'metadataIntegration':
          pulumi.Input.mapInputValue<
            MetadataIntegrationResponseMetastoreV1alpha,
            Map<String, dynamic>
          >(metadataIntegration, (value) => value.toMap()),
      'metadataManagementActivity':
          pulumi.Input.mapInputValue<
            MetadataManagementActivityResponseMetastoreV1alpha,
            Map<String, dynamic>
          >(metadataManagementActivity, (value) => value.toMap()),
      'name': name,
      'network': network,
      'networkConfig':
          pulumi.Input.mapInputValue<
            NetworkConfigResponseMetastoreV1alpha,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'port': port,
      'releaseChannel': releaseChannel,
      'scalingConfig':
          pulumi.Input.mapInputValue<
            ScalingConfigResponseMetastoreV1alpha,
            Map<String, dynamic>
          >(scalingConfig, (value) => value.toMap()),
      'state': state,
      'stateMessage': stateMessage,
      'telemetryConfig':
          pulumi.Input.mapInputValue<
            TelemetryConfigResponseMetastoreV1alpha,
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
        EncryptionConfigResponseMetastoreV1alpha.fromMap,
      ),
      endpointUri: pulumi.decodeInput(map['endpointUri'], pulumi.decodeString),
      hiveMetastoreConfig: pulumi.decodeObjectInput(
        map['hiveMetastoreConfig'],
        HiveMetastoreConfigResponseMetastoreV1alpha.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maintenanceWindow: pulumi.decodeObjectInput(
        map['maintenanceWindow'],
        MaintenanceWindowResponseMetastoreV1alpha.fromMap,
      ),
      metadataIntegration: pulumi.decodeObjectInput(
        map['metadataIntegration'],
        MetadataIntegrationResponseMetastoreV1alpha.fromMap,
      ),
      metadataManagementActivity: pulumi.decodeObjectInput(
        map['metadataManagementActivity'],
        MetadataManagementActivityResponseMetastoreV1alpha.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      networkConfig: pulumi.decodeObjectInput(
        map['networkConfig'],
        NetworkConfigResponseMetastoreV1alpha.fromMap,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      releaseChannel: pulumi.decodeInput(
        map['releaseChannel'],
        pulumi.decodeString,
      ),
      scalingConfig: pulumi.decodeObjectInput(
        map['scalingConfig'],
        ScalingConfigResponseMetastoreV1alpha.fromMap,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      telemetryConfig: pulumi.decodeObjectInput(
        map['telemetryConfig'],
        TelemetryConfigResponseMetastoreV1alpha.fromMap,
      ),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
