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

/// Result data returned by getService.
class const GetServiceMetastoreV1alphaResult({
  /// A Cloud Storage URI (starting with gs://) that specifies where artifacts related to the metastore service are stored.
  final String? artifactGcsUri,

  /// The time when the metastore service was created.
  final String? createTime,

  /// Immutable. The database type that the Metastore service stores its data.
  final String? databaseType,

  /// Immutable. Information used to configure the Dataproc Metastore service to encrypt customer data at rest. Cannot be updated.
  final EncryptionConfigResponseMetastoreV1alpha? encryptionConfig,

  /// The URI of the endpoint used to access the metastore service.
  final String? endpointUri,

  /// Configuration information specific to running Hive metastore software as the metastore service.
  final HiveMetastoreConfigResponseMetastoreV1alpha? hiveMetastoreConfig,

  /// User-defined labels for the metastore service.
  final Map<String, String>? labels,

  /// The one hour maintenance window of the metastore service. This specifies when the service can be restarted for maintenance purposes in UTC time. Maintenance window is not needed for services with the SPANNER database type.
  final MaintenanceWindowResponseMetastoreV1alpha? maintenanceWindow,

  /// Optional. The setting that defines how metastore metadata should be integrated with external services and systems.
  final MetadataIntegrationResponseMetastoreV1alpha? metadataIntegration,

  /// The metadata management activities of the metastore service.
  final MetadataManagementActivityResponseMetastoreV1alpha?
  metadataManagementActivity,

  /// Immutable. The relative resource name of the metastore service, in the following format:projects/{project_number}/locations/{location_id}/services/{service_id}.
  final String? name,

  /// Immutable. The relative resource name of the VPC network on which the instance can be accessed. It is specified in the following form:projects/{project_number}/global/networks/{network_id}.
  final String? network,

  /// The configuration specifying the network settings for the Dataproc Metastore service.
  final NetworkConfigResponseMetastoreV1alpha? networkConfig,

  /// The TCP port at which the metastore service is reached. Default: 9083.
  final int? port,

  /// Immutable. The release channel of the service. If unspecified, defaults to STABLE.
  final String? releaseChannel,

  /// Scaling configuration of the metastore service.
  final ScalingConfigResponseMetastoreV1alpha? scalingConfig,

  /// The current state of the metastore service.
  final String? state,

  /// Additional information about the current state of the metastore service, if available.
  final String? stateMessage,

  /// The configuration specifying telemetry settings for the Dataproc Metastore service. If unspecified defaults to JSON.
  final TelemetryConfigResponseMetastoreV1alpha? telemetryConfig,

  /// The tier of the service.
  final String? tier,

  /// The globally unique resource identifier of the metastore service.
  final String? uid,

  /// The time when the metastore service was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactGcsUri': ?artifactGcsUri,
      'createTime': ?createTime,
      'databaseType': ?databaseType,
      'encryptionConfig': ?encryptionConfig?.toMap(),
      'endpointUri': ?endpointUri,
      'hiveMetastoreConfig': ?hiveMetastoreConfig?.toMap(),
      'labels': ?labels,
      'maintenanceWindow': ?maintenanceWindow?.toMap(),
      'metadataIntegration': ?metadataIntegration?.toMap(),
      'metadataManagementActivity': ?metadataManagementActivity?.toMap(),
      'name': ?name,
      'network': ?network,
      'networkConfig': ?networkConfig?.toMap(),
      'port': ?port,
      'releaseChannel': ?releaseChannel,
      'scalingConfig': ?scalingConfig?.toMap(),
      'state': ?state,
      'stateMessage': ?stateMessage,
      'telemetryConfig': ?telemetryConfig?.toMap(),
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
      encryptionConfig: pulumi.decodeNullableObject(
        map['encryptionConfig'],
        EncryptionConfigResponseMetastoreV1alpha.fromMap,
      ),
      endpointUri: pulumi.decodeOptional(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      hiveMetastoreConfig: pulumi.decodeNullableObject(
        map['hiveMetastoreConfig'],
        HiveMetastoreConfigResponseMetastoreV1alpha.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maintenanceWindow: pulumi.decodeNullableObject(
        map['maintenanceWindow'],
        MaintenanceWindowResponseMetastoreV1alpha.fromMap,
      ),
      metadataIntegration: pulumi.decodeNullableObject(
        map['metadataIntegration'],
        MetadataIntegrationResponseMetastoreV1alpha.fromMap,
      ),
      metadataManagementActivity: pulumi.decodeNullableObject(
        map['metadataManagementActivity'],
        MetadataManagementActivityResponseMetastoreV1alpha.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      networkConfig: pulumi.decodeNullableObject(
        map['networkConfig'],
        NetworkConfigResponseMetastoreV1alpha.fromMap,
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      releaseChannel: pulumi.decodeOptional(
        map['releaseChannel'],
        pulumi.decodeString,
      ),
      scalingConfig: pulumi.decodeNullableObject(
        map['scalingConfig'],
        ScalingConfigResponseMetastoreV1alpha.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeOptional(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      telemetryConfig: pulumi.decodeNullableObject(
        map['telemetryConfig'],
        TelemetryConfigResponseMetastoreV1alpha.fromMap,
      ),
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
