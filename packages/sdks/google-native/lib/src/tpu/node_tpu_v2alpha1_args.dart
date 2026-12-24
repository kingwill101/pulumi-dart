// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_tpu_v2alpha1.dart';
import 'attached_disk_tpu_v2alpha1.dart';
import 'boot_disk_config.dart';
import 'network_config_tpu_v2alpha1.dart';
import 'node_health_tpu_v2alpha1.dart';
import 'scheduling_config_tpu_v2alpha1.dart';
import 'service_account_tpu_v2alpha1.dart';
import 'shielded_instance_config_tpu_v2alpha1.dart';

/// {@template pulumi_tpu_v2alpha1_node_tpu_v2alpha1_args_doc}
/// The set of arguments for Node.
/// {@endtemplate}
/// {@macro pulumi_tpu_v2alpha1_node_tpu_v2alpha1_args_doc}
class const NodeTpuV2alpha1Args({
  /// The AccleratorConfig for the TPU Node.
  final pulumi.Input<AcceleratorConfigTpuV2alpha1?>? acceleratorConfig,

  /// The type of hardware accelerators associated with this node.
  final pulumi.Input<String?>? acceleratorType,

  /// Optional. Whether Autocheckpoint is enabled.
  final pulumi.Input<bool?>? autocheckpointEnabled,

  /// Optional. Boot disk configuration.
  final pulumi.Input<BootDiskConfig?>? bootDiskConfig,

  /// The CIDR block that the TPU node will use when selecting an IP address. This CIDR block must be a /29 block; the Compute Engine networks API forbids a smaller block, and using a larger block would be wasteful (a node can only consume one IP address). Errors will occur if the CIDR block has already been used for a currently existing TPU node, the CIDR block conflicts with any subnetworks in the user's provided network, or the provided network is peered with another network that is using that CIDR block.
  final pulumi.Input<String?>? cidrBlock,

  /// The additional data disks for the Node.
  final pulumi.Input<List<AttachedDiskTpuV2alpha1>?>? dataDisks,

  /// The user-supplied description of the TPU. Maximum of 512 characters.
  final pulumi.Input<String?>? description,

  /// The health status of the TPU node.
  final pulumi.Input<NodeHealthTpuV2alpha1?>? health,

  /// Resource labels to represent user-provided metadata.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Custom metadata to apply to the TPU Node. Can set startup-script and shutdown-script
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Network configurations for the TPU node.
  final pulumi.Input<NetworkConfigTpuV2alpha1?>? networkConfig,

  /// The unqualified resource name.
  final pulumi.Input<String?>? nodeId,
  final pulumi.Input<String?>? project,

  /// Idempotent request UUID.
  final pulumi.Input<String?>? requestId,

  /// The runtime version running in the Node.
  required final pulumi.Input<String> runtimeVersion,

  /// The scheduling options for this node.
  final pulumi.Input<SchedulingConfigTpuV2alpha1?>? schedulingConfig,

  /// The Google Cloud Platform Service Account to be used by the TPU node VMs. If None is specified, the default compute service account will be used.
  final pulumi.Input<ServiceAccountTpuV2alpha1?>? serviceAccount,

  /// Shielded Instance options.
  final pulumi.Input<ShieldedInstanceConfigTpuV2alpha1?>?
  shieldedInstanceConfig,

  /// Tags to apply to the TPU Node. Tags are used to identify valid sources or targets for network firewalls.
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AcceleratorConfigTpuV2alpha1,
            Map<String, dynamic>
          >(acceleratorConfig, (value) => value.toMap()),
      'acceleratorType': ?acceleratorType,
      'autocheckpointEnabled': ?autocheckpointEnabled,
      'bootDiskConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BootDiskConfig,
            Map<String, dynamic>
          >(bootDiskConfig, (value) => value.toMap()),
      'cidrBlock': ?cidrBlock,
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AttachedDiskTpuV2alpha1>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  AttachedDiskTpuV2alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'health':
          ?pulumi.Input.mapOptionalInputValue<NodeHealthTpuV2alpha1, String>(
            health,
            (value) => value.wireValue,
          ),
      'labels': ?labels,
      'location': ?location,
      'metadata': ?metadata,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfigTpuV2alpha1,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'nodeId': ?nodeId,
      'project': ?project,
      'requestId': ?requestId,
      'runtimeVersion': runtimeVersion,
      'schedulingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SchedulingConfigTpuV2alpha1,
            Map<String, dynamic>
          >(schedulingConfig, (value) => value.toMap()),
      'serviceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAccountTpuV2alpha1,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
      'shieldedInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ShieldedInstanceConfigTpuV2alpha1,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorConfig: pulumi.decodeOptionalObjectInput(
        map['acceleratorConfig'],
        AcceleratorConfigTpuV2alpha1.fromMap,
      ),
      acceleratorType: pulumi.decodeOptionalInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      autocheckpointEnabled: pulumi.decodeOptionalInput(
        map['autocheckpointEnabled'],
        pulumi.decodeBool,
      ),
      bootDiskConfig: pulumi.decodeOptionalObjectInput(
        map['bootDiskConfig'],
        BootDiskConfig.fromMap,
      ),
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) =>
            pulumi.decodeObjectList(value, AttachedDiskTpuV2alpha1.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      health: pulumi.decodeEnumOptionalInput(
        map['health'],
        NodeHealthTpuV2alpha1.fromValue,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        NetworkConfigTpuV2alpha1.fromMap,
      ),
      nodeId: pulumi.decodeOptionalInput(map['nodeId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      schedulingConfig: pulumi.decodeOptionalObjectInput(
        map['schedulingConfig'],
        SchedulingConfigTpuV2alpha1.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalObjectInput(
        map['serviceAccount'],
        ServiceAccountTpuV2alpha1.fromMap,
      ),
      shieldedInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['shieldedInstanceConfig'],
        ShieldedInstanceConfigTpuV2alpha1.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
