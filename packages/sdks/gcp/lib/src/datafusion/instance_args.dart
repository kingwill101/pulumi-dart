// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_accelerator.dart';
import 'instance_crypto_key_config.dart';
import 'instance_event_publish_config.dart';
import 'instance_maintenance_policy.dart';
import 'instance_network_config.dart';

/// {@template pulumi_datafusion_instance_instance_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_datafusion_instance_instance_args_doc}
class const InstanceArgs({
  /// List of accelerators enabled for this CDF instance.
  /// If accelerators are enabled it is possible a permadiff will be created with the Options field.
  /// Users will need to either manually update their state file to include these diffed options, or include the field in a lifecycle ignore changes block.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceAccelerator>?>? accelerators,

  /// The crypto key configuration. This field is used by the Customer-Managed Encryption Keys (CMEK) feature.
  /// Structure is documented below.
  final pulumi.Input<InstanceCryptoKeyConfig?>? cryptoKeyConfig,

  /// User-managed service account to set on Dataproc when Cloud Data Fusion creates Dataproc to run data processing pipelines.
  final pulumi.Input<String?>? dataprocServiceAccount,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of the instance.
  final pulumi.Input<String?>? description,

  /// Display name for an instance.
  final pulumi.Input<String?>? displayName,

  /// Option to enable granular role-based access control.
  final pulumi.Input<bool?>? enableRbac,

  /// Option to enable Stackdriver Logging.
  final pulumi.Input<bool?>? enableStackdriverLogging,

  /// Option to enable Stackdriver Monitoring.
  final pulumi.Input<bool?>? enableStackdriverMonitoring,

  /// Option to enable and pass metadata for event publishing.
  /// Structure is documented below.
  final pulumi.Input<InstanceEventPublishConfig?>? eventPublishConfig,

  /// The resource labels for instance to use to annotate any related underlying resources,
  /// such as Compute Engine VMs.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Configure the maintenance policy for this instance.
  /// Structure is documented below.
  final pulumi.Input<InstanceMaintenancePolicy?>? maintenancePolicy,

  /// The ID of the instance or a fully qualified identifier for the instance.
  final pulumi.Input<String?>? name,

  /// Network configuration options. These are required when a private Data Fusion instance is to be created.
  /// Structure is documented below.
  final pulumi.Input<InstanceNetworkConfig?>? networkConfig,

  /// Map of additional options used to configure the behavior of Data Fusion instance.
  final pulumi.Input<Map<String, String>?>? options,

  /// Current patch revision of the Data Fusion.
  final pulumi.Input<String?>? patchRevision,

  /// Specifies whether the Data Fusion instance should be private. If set to
  /// true, all Data Fusion nodes will have private IP addresses and will not be
  /// able to access the public internet.
  final pulumi.Input<bool?>? privateInstance,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region of the Data Fusion instance.
  final pulumi.Input<String?>? region,

  /// A map of resource manager tags.
  /// Resource manager tag keys and values have the same definition as resource manager tags.
  /// Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/{tag_value_id}.
  /// The field is ignored (both PUT & PATCH) when empty.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Represents the type of Data Fusion instance. Each type is configured with
  /// the default settings for processing and memory.
  /// - BASIC: Basic Data Fusion instance. In Basic type, the user will be able to create data pipelines
  /// using point and click UI. However, there are certain limitations, such as fewer number
  /// of concurrent pipelines, no support for streaming pipelines, etc.
  /// - ENTERPRISE: Enterprise Data Fusion instance. In Enterprise type, the user will have more features
  /// available, such as support for streaming pipelines, higher number of concurrent pipelines, etc.
  /// - DEVELOPER: Developer Data Fusion instance. In Developer type, the user will have all features available but
  /// with restrictive capabilities. This is to help enterprises design and develop their data ingestion and integration
  /// pipelines at low cost.
  /// Possible values are: `BASIC`, `ENTERPRISE`, `DEVELOPER`.
  required final pulumi.Input<String> type,

  /// Current version of the Data Fusion.
  final pulumi.Input<String?>? version,

  /// Name of the zone in which the Data Fusion instance will be created. Only DEVELOPER instances use this field.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceAccelerator>,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cryptoKeyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceCryptoKeyConfig,
            Map<String, dynamic>
          >(cryptoKeyConfig, (value) => value.toMap()),
      'dataprocServiceAccount': ?dataprocServiceAccount,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'enableRbac': ?enableRbac,
      'enableStackdriverLogging': ?enableStackdriverLogging,
      'enableStackdriverMonitoring': ?enableStackdriverMonitoring,
      'eventPublishConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceEventPublishConfig,
            Map<String, dynamic>
          >(eventPublishConfig, (value) => value.toMap()),
      'labels': ?labels,
      'maintenancePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMaintenancePolicy,
            Map<String, dynamic>
          >(maintenancePolicy, (value) => value.toMap()),
      'name': ?name,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'options': ?options,
      'patchRevision': ?patchRevision,
      'privateInstance': ?privateInstance,
      'project': ?project,
      'region': ?region,
      'tags': ?tags,
      'type': type,
      'version': ?version,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeOptionalInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(value, InstanceAccelerator.fromMap),
      ),
      cryptoKeyConfig: pulumi.decodeOptionalObjectInput(
        map['cryptoKeyConfig'],
        InstanceCryptoKeyConfig.fromMap,
      ),
      dataprocServiceAccount: pulumi.decodeOptionalInput(
        map['dataprocServiceAccount'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableRbac: pulumi.decodeOptionalInput(
        map['enableRbac'],
        pulumi.decodeBool,
      ),
      enableStackdriverLogging: pulumi.decodeOptionalInput(
        map['enableStackdriverLogging'],
        pulumi.decodeBool,
      ),
      enableStackdriverMonitoring: pulumi.decodeOptionalInput(
        map['enableStackdriverMonitoring'],
        pulumi.decodeBool,
      ),
      eventPublishConfig: pulumi.decodeOptionalObjectInput(
        map['eventPublishConfig'],
        InstanceEventPublishConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maintenancePolicy: pulumi.decodeOptionalObjectInput(
        map['maintenancePolicy'],
        InstanceMaintenancePolicy.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        InstanceNetworkConfig.fromMap,
      ),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      patchRevision: pulumi.decodeOptionalInput(
        map['patchRevision'],
        pulumi.decodeString,
      ),
      privateInstance: pulumi.decodeOptionalInput(
        map['privateInstance'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
