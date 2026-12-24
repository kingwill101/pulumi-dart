// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_config.dart';
import 'hive_metastore_config.dart';
import 'maintenance_window.dart';
import 'metadata_integration.dart';
import 'network_config.dart';
import 'scaling_config.dart';
import 'service_database_type.dart';
import 'service_release_channel.dart';
import 'service_tier.dart';
import 'telemetry_config.dart';

/// {@template pulumi_metastore_v1_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_metastore_v1_service_args_doc}
class const ServiceArgs({
  /// Immutable. The database type that the Metastore service stores its data.
  final pulumi.Input<ServiceDatabaseType?>? databaseType,

  /// Immutable. Information used to configure the Dataproc Metastore service to encrypt customer data at rest. Cannot be updated.
  final pulumi.Input<EncryptionConfig?>? encryptionConfig,

  /// Configuration information specific to running Hive metastore software as the metastore service.
  final pulumi.Input<HiveMetastoreConfig?>? hiveMetastoreConfig,

  /// User-defined labels for the metastore service.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// The one hour maintenance window of the metastore service. This specifies when the service can be restarted for maintenance purposes in UTC time. Maintenance window is not needed for services with the SPANNER database type.
  final pulumi.Input<MaintenanceWindow?>? maintenanceWindow,

  /// Optional. The setting that defines how metastore metadata should be integrated with external services and systems.
  final pulumi.Input<MetadataIntegration?>? metadataIntegration,

  /// Immutable. The relative resource name of the metastore service, in the following format:projects/{project_number}/locations/{location_id}/services/{service_id}.
  final pulumi.Input<String?>? name,

  /// Immutable. The relative resource name of the VPC network on which the instance can be accessed. It is specified in the following form:projects/{project_number}/global/networks/{network_id}.
  final pulumi.Input<String?>? network,

  /// The configuration specifying the network settings for the Dataproc Metastore service.
  final pulumi.Input<NetworkConfig?>? networkConfig,

  /// The TCP port at which the metastore service is reached. Default: 9083.
  final pulumi.Input<int?>? port,
  final pulumi.Input<String?>? project,

  /// Immutable. The release channel of the service. If unspecified, defaults to STABLE.
  final pulumi.Input<ServiceReleaseChannel?>? releaseChannel,

  /// Optional. A request ID. Specify a unique request ID to allow the server to ignore the request if it has completed. The server will ignore subsequent requests that provide a duplicate request ID for at least 60 minutes after the first request.For example, if an initial request times out, followed by another request with the same request ID, the server ignores the second request to prevent the creation of duplicate commitments.The request ID must be a valid UUID (https://en.wikipedia.org/wiki/Universally_unique_identifier#Format) A zero UUID (00000000-0000-0000-0000-000000000000) is not supported.
  final pulumi.Input<String?>? requestId,

  /// Scaling configuration of the metastore service.
  final pulumi.Input<ScalingConfig?>? scalingConfig,

  /// Required. The ID of the metastore service, which is used as the final component of the metastore service's name.This value must be between 2 and 63 characters long inclusive, begin with a letter, end with a letter or number, and consist of alpha-numeric ASCII characters or hyphens.
  required final pulumi.Input<String> serviceId,

  /// The configuration specifying telemetry settings for the Dataproc Metastore service. If unspecified defaults to JSON.
  final pulumi.Input<TelemetryConfig?>? telemetryConfig,

  /// The tier of the service.
  final pulumi.Input<ServiceTier?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseType':
          ?pulumi.Input.mapOptionalInputValue<ServiceDatabaseType, String>(
            databaseType,
            (value) => value.wireValue,
          ),
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'hiveMetastoreConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HiveMetastoreConfig,
            Map<String, dynamic>
          >(hiveMetastoreConfig, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'metadataIntegration':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataIntegration,
            Map<String, dynamic>
          >(metadataIntegration, (value) => value.toMap()),
      'name': ?name,
      'network': ?network,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'port': ?port,
      'project': ?project,
      'releaseChannel':
          ?pulumi.Input.mapOptionalInputValue<ServiceReleaseChannel, String>(
            releaseChannel,
            (value) => value.wireValue,
          ),
      'requestId': ?requestId,
      'scalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ScalingConfig,
            Map<String, dynamic>
          >(scalingConfig, (value) => value.toMap()),
      'serviceId': serviceId,
      'telemetryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryConfig,
            Map<String, dynamic>
          >(telemetryConfig, (value) => value.toMap()),
      'tier': ?pulumi.Input.mapOptionalInputValue<ServiceTier, String>(
        tier,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseType: pulumi.decodeEnumOptionalInput(
        map['databaseType'],
        ServiceDatabaseType.fromValue,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        EncryptionConfig.fromMap,
      ),
      hiveMetastoreConfig: pulumi.decodeOptionalObjectInput(
        map['hiveMetastoreConfig'],
        HiveMetastoreConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        MaintenanceWindow.fromMap,
      ),
      metadataIntegration: pulumi.decodeOptionalObjectInput(
        map['metadataIntegration'],
        MetadataIntegration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        NetworkConfig.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      releaseChannel: pulumi.decodeEnumOptionalInput(
        map['releaseChannel'],
        ServiceReleaseChannel.fromValue,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      scalingConfig: pulumi.decodeOptionalObjectInput(
        map['scalingConfig'],
        ScalingConfig.fromMap,
      ),
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
      telemetryConfig: pulumi.decodeOptionalObjectInput(
        map['telemetryConfig'],
        TelemetryConfig.fromMap,
      ),
      tier: pulumi.decodeEnumOptionalInput(map['tier'], ServiceTier.fromValue),
    );
  }
}
