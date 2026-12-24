// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_response_tpu_v2alpha1.dart';
import 'attached_disk_response_tpu_v2alpha1.dart';
import 'boot_disk_config_response.dart';
import 'network_config_response_tpu_v2alpha1.dart';
import 'network_endpoint_response_tpu_v2alpha1.dart';
import 'scheduling_config_response_tpu_v2alpha1.dart';
import 'service_account_response_tpu_v2alpha1.dart';
import 'shielded_instance_config_response_tpu_v2alpha1.dart';
import 'symptom_response_tpu_v2alpha1.dart';

/// A TPU instance.
class const NodeResponse({
  /// The AccleratorConfig for the TPU Node.
  required final pulumi.Input<AcceleratorConfigResponseTpuV2alpha1>
  acceleratorConfig,

  /// The type of hardware accelerators associated with this node.
  required final pulumi.Input<String> acceleratorType,

  /// The API version that created this Node.
  required final pulumi.Input<String> apiVersion,

  /// Optional. Whether Autocheckpoint is enabled.
  required final pulumi.Input<bool> autocheckpointEnabled,

  /// Optional. Boot disk configuration.
  required final pulumi.Input<BootDiskConfigResponse> bootDiskConfig,

  /// The CIDR block that the TPU node will use when selecting an IP address. This CIDR block must be a /29 block; the Compute Engine networks API forbids a smaller block, and using a larger block would be wasteful (a node can only consume one IP address). Errors will occur if the CIDR block has already been used for a currently existing TPU node, the CIDR block conflicts with any subnetworks in the user's provided network, or the provided network is peered with another network that is using that CIDR block.
  required final pulumi.Input<String> cidrBlock,

  /// The time when the node was created.
  required final pulumi.Input<String> createTime,

  /// The additional data disks for the Node.
  required final pulumi.Input<List<AttachedDiskResponseTpuV2alpha1>> dataDisks,

  /// The user-supplied description of the TPU. Maximum of 512 characters.
  required final pulumi.Input<String> description,

  /// The health status of the TPU node.
  required final pulumi.Input<String> health,

  /// If this field is populated, it contains a description of why the TPU Node is unhealthy.
  required final pulumi.Input<String> healthDescription,

  /// Resource labels to represent user-provided metadata.
  required final pulumi.Input<Map<String, String>> labels,

  /// Custom metadata to apply to the TPU Node. Can set startup-script and shutdown-script
  required final pulumi.Input<Map<String, String>> metadata,

  /// Whether the Node belongs to a Multislice group.
  required final pulumi.Input<bool> multisliceNode,

  /// Immutable. The name of the TPU.
  required final pulumi.Input<String> name,

  /// Network configurations for the TPU node.
  required final pulumi.Input<NetworkConfigResponseTpuV2alpha1> networkConfig,

  /// The network endpoints where TPU workers can be accessed and sent work. It is recommended that runtime clients of the node reach out to the 0th entry in this map first.
  required final pulumi.Input<List<NetworkEndpointResponseTpuV2alpha1>>
  networkEndpoints,

  /// The qualified name of the QueuedResource that requested this Node.
  required final pulumi.Input<String> queuedResource,

  /// The runtime version running in the Node.
  required final pulumi.Input<String> runtimeVersion,

  /// The scheduling options for this node.
  required final pulumi.Input<SchedulingConfigResponseTpuV2alpha1>
  schedulingConfig,

  /// The Google Cloud Platform Service Account to be used by the TPU node VMs. If None is specified, the default compute service account will be used.
  required final pulumi.Input<ServiceAccountResponseTpuV2alpha1> serviceAccount,

  /// Shielded Instance options.
  required final pulumi.Input<ShieldedInstanceConfigResponseTpuV2alpha1>
  shieldedInstanceConfig,

  /// The current state for the TPU Node.
  required final pulumi.Input<String> state,

  /// The Symptoms that have occurred to the TPU Node.
  required final pulumi.Input<List<SymptomResponseTpuV2alpha1>> symptoms,

  /// Tags to apply to the TPU Node. Tags are used to identify valid sources or targets for network firewalls.
  required final pulumi.Input<List<String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorConfig':
          pulumi.Input.mapInputValue<
            AcceleratorConfigResponseTpuV2alpha1,
            Map<String, dynamic>
          >(acceleratorConfig, (value) => value.toMap()),
      'acceleratorType': acceleratorType,
      'apiVersion': apiVersion,
      'autocheckpointEnabled': autocheckpointEnabled,
      'bootDiskConfig':
          pulumi.Input.mapInputValue<
            BootDiskConfigResponse,
            Map<String, dynamic>
          >(bootDiskConfig, (value) => value.toMap()),
      'cidrBlock': cidrBlock,
      'createTime': createTime,
      'dataDisks':
          pulumi.Input.mapInputValue<
            List<AttachedDiskResponseTpuV2alpha1>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  AttachedDiskResponseTpuV2alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': description,
      'health': health,
      'healthDescription': healthDescription,
      'labels': labels,
      'metadata': metadata,
      'multisliceNode': multisliceNode,
      'name': name,
      'networkConfig':
          pulumi.Input.mapInputValue<
            NetworkConfigResponseTpuV2alpha1,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'networkEndpoints':
          pulumi.Input.mapInputValue<
            List<NetworkEndpointResponseTpuV2alpha1>,
            List<Map<String, dynamic>>
          >(
            networkEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkEndpointResponseTpuV2alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queuedResource': queuedResource,
      'runtimeVersion': runtimeVersion,
      'schedulingConfig':
          pulumi.Input.mapInputValue<
            SchedulingConfigResponseTpuV2alpha1,
            Map<String, dynamic>
          >(schedulingConfig, (value) => value.toMap()),
      'serviceAccount':
          pulumi.Input.mapInputValue<
            ServiceAccountResponseTpuV2alpha1,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
      'shieldedInstanceConfig':
          pulumi.Input.mapInputValue<
            ShieldedInstanceConfigResponseTpuV2alpha1,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'state': state,
      'symptoms':
          pulumi.Input.mapInputValue<
            List<SymptomResponseTpuV2alpha1>,
            List<Map<String, dynamic>>
          >(
            symptoms,
            (value) =>
                pulumi.Input.encodeList<
                  SymptomResponseTpuV2alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorConfig: pulumi.decodeObjectInput(
        map['acceleratorConfig'],
        AcceleratorConfigResponseTpuV2alpha1.fromMap,
      ),
      acceleratorType: pulumi.decodeInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      apiVersion: pulumi.decodeInput(map['apiVersion'], pulumi.decodeString),
      autocheckpointEnabled: pulumi.decodeInput(
        map['autocheckpointEnabled'],
        pulumi.decodeBool,
      ),
      bootDiskConfig: pulumi.decodeObjectInput(
        map['bootDiskConfig'],
        BootDiskConfigResponse.fromMap,
      ),
      cidrBlock: pulumi.decodeInput(map['cidrBlock'], pulumi.decodeString),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      dataDisks: pulumi.decodeInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          AttachedDiskResponseTpuV2alpha1.fromMap,
        ),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      health: pulumi.decodeInput(map['health'], pulumi.decodeString),
      healthDescription: pulumi.decodeInput(
        map['healthDescription'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      multisliceNode: pulumi.decodeInput(
        map['multisliceNode'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeObjectInput(
        map['networkConfig'],
        NetworkConfigResponseTpuV2alpha1.fromMap,
      ),
      networkEndpoints: pulumi.decodeInput(
        map['networkEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkEndpointResponseTpuV2alpha1.fromMap,
        ),
      ),
      queuedResource: pulumi.decodeInput(
        map['queuedResource'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      schedulingConfig: pulumi.decodeObjectInput(
        map['schedulingConfig'],
        SchedulingConfigResponseTpuV2alpha1.fromMap,
      ),
      serviceAccount: pulumi.decodeObjectInput(
        map['serviceAccount'],
        ServiceAccountResponseTpuV2alpha1.fromMap,
      ),
      shieldedInstanceConfig: pulumi.decodeObjectInput(
        map['shieldedInstanceConfig'],
        ShieldedInstanceConfigResponseTpuV2alpha1.fromMap,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      symptoms: pulumi.decodeInput(
        map['symptoms'],
        (value) =>
            pulumi.decodeObjectList(value, SymptomResponseTpuV2alpha1.fromMap),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
