// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metastore_service_encryption_config.dart';
import 'metastore_service_hive_metastore_config.dart';
import 'metastore_service_maintenance_window.dart';
import 'metastore_service_metadata_integration.dart';
import 'metastore_service_network_config.dart';
import 'metastore_service_scaling_config.dart';
import 'metastore_service_scheduled_backup.dart';
import 'metastore_service_telemetry_config.dart';

/// Input properties used for looking up and filtering MetastoreService resources.
class const MetastoreServiceState({
  /// A Cloud Storage URI (starting with gs://) that specifies where artifacts related to the metastore service are stored.
  final pulumi.Input<String?>? artifactGcsUri,

  /// Output only. The time when the metastore service was created.
  final pulumi.Input<String?>? createTime,

  /// The database type that the Metastore service stores its data.
  /// Default value is `MYSQL`.
  /// Possible values are: `MYSQL`, `SPANNER`.
  final pulumi.Input<String?>? databaseType,

  /// The deletion policy for the Dataproc Metastore service. Setting `FORCE` will also delete
  /// the PSC forwarding rules and reserved internal addresses created by the Dataproc Metastore
  /// service agent in consumer subnetworks when the service is deleted. Defaults to `DELETE`.
  ///
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", the resource is deleted directly. PSC endpoints in consumer
  /// subnetworks will be deleted asynchronously by the API.
  ///
  /// Possible values: `DELETE`, `FORCE`, `PREVENT`, `ABANDON`.
  final pulumi.Input<String?>? deletionPolicy,

  /// Indicates if the dataproc metastore should be protected against accidental deletions.
  final pulumi.Input<bool?>? deletionProtection,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Information used to configure the Dataproc Metastore service to encrypt
  /// customer data at rest.
  /// Structure is documented below.
  final pulumi.Input<MetastoreServiceEncryptionConfig?>? encryptionConfig,

  /// The URI of the endpoint used to access the metastore service.
  final pulumi.Input<String?>? endpointUri,

  /// Configuration information specific to running Hive metastore software as the metastore service.
  /// Structure is documented below.
  final pulumi.Input<MetastoreServiceHiveMetastoreConfig?>? hiveMetastoreConfig,

  /// User-defined labels for the metastore service.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location where the metastore service should reside.
  /// The default value is `global`.
  final pulumi.Input<String?>? location,

  /// The one hour maintenance window of the metastore service.
  /// This specifies when the service can be restarted for maintenance purposes in UTC time.
  /// Maintenance window is not needed for services with the `SPANNER` database type.
  /// Structure is documented below.
  final pulumi.Input<MetastoreServiceMaintenanceWindow?>? maintenanceWindow,

  /// The setting that defines how metastore metadata should be integrated with external services and systems.
  /// Structure is documented below.
  final pulumi.Input<MetastoreServiceMetadataIntegration?>? metadataIntegration,

  /// The relative resource name of the metastore service.
  final pulumi.Input<String?>? name,

  /// The relative resource name of the VPC network on which the instance can be accessed. It is specified in the following form:
  /// "projects/{projectNumber}/global/networks/{network_id}".
  final pulumi.Input<String?>? network,

  /// The configuration specifying the network settings for the Dataproc Metastore service.
  /// Structure is documented below.
  final pulumi.Input<MetastoreServiceNetworkConfig?>? networkConfig,

  /// The TCP port at which the metastore service is reached. Default: 9083.
  final pulumi.Input<int?>? port,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The release channel of the service. If unspecified, defaults to `STABLE`.
  /// Default value is `STABLE`.
  /// Possible values are: `CANARY`, `STABLE`.
  final pulumi.Input<String?>? releaseChannel,

  /// Represents the scaling configuration of a metastore service.
  /// Structure is documented below.
  final pulumi.Input<MetastoreServiceScalingConfig?>? scalingConfig,

  /// The configuration of scheduled backup for the metastore service.
  /// Structure is documented below.
  final pulumi.Input<MetastoreServiceScheduledBackup?>? scheduledBackup,

  /// The ID of the metastore service. The id must contain only letters (a-z, A-Z), numbers (0-9), underscores (_),
  /// and hyphens (-). Cannot begin or end with underscore or hyphen. Must consist of between
  /// 3 and 63 characters.
  final pulumi.Input<String?>? serviceId,

  /// The current state of the metastore service.
  final pulumi.Input<String?>? state,

  /// Additional information about the current state of the metastore service, if available.
  final pulumi.Input<String?>? stateMessage,

  /// A map of resource manager tags.
  /// Resource manager tag keys and values have the same definition as resource manager tags.
  /// Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/{tag_value_id}.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The configuration specifying telemetry settings for the Dataproc Metastore service. If unspecified defaults to JSON.
  /// Structure is documented below.
  final pulumi.Input<MetastoreServiceTelemetryConfig?>? telemetryConfig,

  /// The tier of the service.
  /// Possible values are: `DEVELOPER`, `ENTERPRISE`.
  final pulumi.Input<String?>? tier,

  /// The globally unique resource identifier of the metastore service.
  final pulumi.Input<String?>? uid,

  /// Output only. The time when the metastore service was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactGcsUri': ?artifactGcsUri,
      'createTime': ?createTime,
      'databaseType': ?databaseType,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'effectiveLabels': ?effectiveLabels,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreServiceEncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'endpointUri': ?endpointUri,
      'hiveMetastoreConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreServiceHiveMetastoreConfig,
            Map<String, dynamic>
          >(hiveMetastoreConfig, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreServiceMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'metadataIntegration':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreServiceMetadataIntegration,
            Map<String, dynamic>
          >(metadataIntegration, (value) => value.toMap()),
      'name': ?name,
      'network': ?network,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreServiceNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'port': ?port,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'releaseChannel': ?releaseChannel,
      'scalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreServiceScalingConfig,
            Map<String, dynamic>
          >(scalingConfig, (value) => value.toMap()),
      'scheduledBackup':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreServiceScheduledBackup,
            Map<String, dynamic>
          >(scheduledBackup, (value) => value.toMap()),
      'serviceId': ?serviceId,
      'state': ?state,
      'stateMessage': ?stateMessage,
      'tags': ?tags,
      'telemetryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreServiceTelemetryConfig,
            Map<String, dynamic>
          >(telemetryConfig, (value) => value.toMap()),
      'tier': ?tier,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactGcsUri: pulumi.decodeOptionalInput(
        map['artifactGcsUri'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      databaseType: pulumi.decodeOptionalInput(
        map['databaseType'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        MetastoreServiceEncryptionConfig.fromMap,
      ),
      endpointUri: pulumi.decodeOptionalInput(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      hiveMetastoreConfig: pulumi.decodeOptionalObjectInput(
        map['hiveMetastoreConfig'],
        MetastoreServiceHiveMetastoreConfig.fromMap,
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
        MetastoreServiceMaintenanceWindow.fromMap,
      ),
      metadataIntegration: pulumi.decodeOptionalObjectInput(
        map['metadataIntegration'],
        MetastoreServiceMetadataIntegration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        MetastoreServiceNetworkConfig.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      releaseChannel: pulumi.decodeOptionalInput(
        map['releaseChannel'],
        pulumi.decodeString,
      ),
      scalingConfig: pulumi.decodeOptionalObjectInput(
        map['scalingConfig'],
        MetastoreServiceScalingConfig.fromMap,
      ),
      scheduledBackup: pulumi.decodeOptionalObjectInput(
        map['scheduledBackup'],
        MetastoreServiceScheduledBackup.fromMap,
      ),
      serviceId: pulumi.decodeOptionalInput(
        map['serviceId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeOptionalInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      telemetryConfig: pulumi.decodeOptionalObjectInput(
        map['telemetryConfig'],
        MetastoreServiceTelemetryConfig.fromMap,
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
