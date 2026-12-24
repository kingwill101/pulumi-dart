// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'crypto_key_config_datafusion_v1beta1.dart';
import 'event_publish_config_datafusion_v1beta1.dart';
import 'instance_type_datafusion_v1beta1.dart';
import 'network_config_datafusion_v1beta1.dart';

/// {@template pulumi_datafusion_v1beta1_instance_datafusion_v1beta1_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_datafusion_v1beta1_instance_datafusion_v1beta1_args_doc}
class const InstanceDatafusionV1beta1Args({
  /// The crypto key configuration. This field is used by the Customer-Managed Encryption Keys (CMEK) feature.
  final pulumi.Input<CryptoKeyConfigDatafusionV1beta1?>? cryptoKeyConfig,

  /// User-managed service account to set on Dataproc when Cloud Data Fusion creates Dataproc to run data processing pipelines. This allows users to have fine-grained access control on Dataproc's accesses to cloud resources.
  final pulumi.Input<String?>? dataprocServiceAccount,

  /// A description of this instance.
  final pulumi.Input<String?>? description,

  /// Display name for an instance.
  final pulumi.Input<String?>? displayName,

  /// Option to enable granular role-based access control.
  final pulumi.Input<bool?>? enableRbac,

  /// Option to enable Stackdriver Logging.
  final pulumi.Input<bool?>? enableStackdriverLogging,

  /// Option to enable Stackdriver Monitoring.
  final pulumi.Input<bool?>? enableStackdriverMonitoring,

  /// Option to enable zone separation.
  final pulumi.Input<bool?>? enableZoneSeparation,

  /// Option to enable and pass metadata for event publishing.
  final pulumi.Input<EventPublishConfigDatafusionV1beta1?>? eventPublishConfig,

  /// Required. The name of the instance to create.
  required final pulumi.Input<String> instanceId,

  /// The resource labels for instance to use to annotate any related underlying resources such as Compute Engine VMs. The character '=' is not allowed to be used within the labels.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Network configuration options. These are required when a private Data Fusion instance is to be created.
  final pulumi.Input<NetworkConfigDatafusionV1beta1?>? networkConfig,

  /// Map of additional options used to configure the behavior of Data Fusion instance.
  final pulumi.Input<Map<String, String>?>? options,

  /// Optional. Current patch revision of the Data Fusion.
  final pulumi.Input<String?>? patchRevision,

  /// Specifies whether the Data Fusion instance should be private. If set to true, all Data Fusion nodes will have private IP addresses and will not be able to access the public internet.
  final pulumi.Input<bool?>? privateInstance,
  final pulumi.Input<String?>? project,

  /// Instance type.
  required final pulumi.Input<InstanceTypeDatafusionV1beta1> type,

  /// Current version of Data Fusion.
  final pulumi.Input<String?>? version,

  /// Name of the zone in which the Data Fusion instance will be created. Only DEVELOPER instances use this field.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoKeyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CryptoKeyConfigDatafusionV1beta1,
            Map<String, dynamic>
          >(cryptoKeyConfig, (value) => value.toMap()),
      'dataprocServiceAccount': ?dataprocServiceAccount,
      'description': ?description,
      'displayName': ?displayName,
      'enableRbac': ?enableRbac,
      'enableStackdriverLogging': ?enableStackdriverLogging,
      'enableStackdriverMonitoring': ?enableStackdriverMonitoring,
      'enableZoneSeparation': ?enableZoneSeparation,
      'eventPublishConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventPublishConfigDatafusionV1beta1,
            Map<String, dynamic>
          >(eventPublishConfig, (value) => value.toMap()),
      'instanceId': instanceId,
      'labels': ?labels,
      'location': ?location,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfigDatafusionV1beta1,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'options': ?options,
      'patchRevision': ?patchRevision,
      'privateInstance': ?privateInstance,
      'project': ?project,
      'type': pulumi.Input.mapInputValue<InstanceTypeDatafusionV1beta1, String>(
        type,
        (value) => value.wireValue,
      ),
      'version': ?version,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKeyConfig: pulumi.decodeOptionalObjectInput(
        map['cryptoKeyConfig'],
        CryptoKeyConfigDatafusionV1beta1.fromMap,
      ),
      dataprocServiceAccount: pulumi.decodeOptionalInput(
        map['dataprocServiceAccount'],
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
      enableZoneSeparation: pulumi.decodeOptionalInput(
        map['enableZoneSeparation'],
        pulumi.decodeBool,
      ),
      eventPublishConfig: pulumi.decodeOptionalObjectInput(
        map['eventPublishConfig'],
        EventPublishConfigDatafusionV1beta1.fromMap,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        NetworkConfigDatafusionV1beta1.fromMap,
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
      type: pulumi.decodeEnumInput(
        map['type'],
        InstanceTypeDatafusionV1beta1.fromValue,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
