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

/// Result data returned by getNode.
class const GetNodeTpuV2alpha1Result({
  /// The AccleratorConfig for the TPU Node.
  final AcceleratorConfigResponseTpuV2alpha1? acceleratorConfig,

  /// The type of hardware accelerators associated with this node.
  final String? acceleratorType,

  /// The API version that created this Node.
  final String? apiVersion,

  /// Optional. Whether Autocheckpoint is enabled.
  final bool? autocheckpointEnabled,

  /// Optional. Boot disk configuration.
  final BootDiskConfigResponse? bootDiskConfig,

  /// The CIDR block that the TPU node will use when selecting an IP address. This CIDR block must be a /29 block; the Compute Engine networks API forbids a smaller block, and using a larger block would be wasteful (a node can only consume one IP address). Errors will occur if the CIDR block has already been used for a currently existing TPU node, the CIDR block conflicts with any subnetworks in the user's provided network, or the provided network is peered with another network that is using that CIDR block.
  final String? cidrBlock,

  /// The time when the node was created.
  final String? createTime,

  /// The additional data disks for the Node.
  final List<AttachedDiskResponseTpuV2alpha1>? dataDisks,

  /// The user-supplied description of the TPU. Maximum of 512 characters.
  final String? description,

  /// The health status of the TPU node.
  final String? health,

  /// If this field is populated, it contains a description of why the TPU Node is unhealthy.
  final String? healthDescription,

  /// Resource labels to represent user-provided metadata.
  final Map<String, String>? labels,

  /// Custom metadata to apply to the TPU Node. Can set startup-script and shutdown-script
  final Map<String, String>? metadata,

  /// Whether the Node belongs to a Multislice group.
  final bool? multisliceNode,

  /// Immutable. The name of the TPU.
  final String? name,

  /// Network configurations for the TPU node.
  final NetworkConfigResponseTpuV2alpha1? networkConfig,

  /// The network endpoints where TPU workers can be accessed and sent work. It is recommended that runtime clients of the node reach out to the 0th entry in this map first.
  final List<NetworkEndpointResponseTpuV2alpha1>? networkEndpoints,

  /// The qualified name of the QueuedResource that requested this Node.
  final String? queuedResource,

  /// The runtime version running in the Node.
  final String? runtimeVersion,

  /// The scheduling options for this node.
  final SchedulingConfigResponseTpuV2alpha1? schedulingConfig,

  /// The Google Cloud Platform Service Account to be used by the TPU node VMs. If None is specified, the default compute service account will be used.
  final ServiceAccountResponseTpuV2alpha1? serviceAccount,

  /// Shielded Instance options.
  final ShieldedInstanceConfigResponseTpuV2alpha1? shieldedInstanceConfig,

  /// The current state for the TPU Node.
  final String? state,

  /// The Symptoms that have occurred to the TPU Node.
  final List<SymptomResponseTpuV2alpha1>? symptoms,

  /// Tags to apply to the TPU Node. Tags are used to identify valid sources or targets for network firewalls.
  final List<String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorConfig': ?acceleratorConfig?.toMap(),
      'acceleratorType': ?acceleratorType,
      'apiVersion': ?apiVersion,
      'autocheckpointEnabled': ?autocheckpointEnabled,
      'bootDiskConfig': ?bootDiskConfig?.toMap(),
      'cidrBlock': ?cidrBlock,
      'createTime': ?createTime,
      'dataDisks': ?switch (dataDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AttachedDiskResponseTpuV2alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'health': ?health,
      'healthDescription': ?healthDescription,
      'labels': ?labels,
      'metadata': ?metadata,
      'multisliceNode': ?multisliceNode,
      'name': ?name,
      'networkConfig': ?networkConfig?.toMap(),
      'networkEndpoints': ?switch (networkEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkEndpointResponseTpuV2alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'queuedResource': ?queuedResource,
      'runtimeVersion': ?runtimeVersion,
      'schedulingConfig': ?schedulingConfig?.toMap(),
      'serviceAccount': ?serviceAccount?.toMap(),
      'shieldedInstanceConfig': ?shieldedInstanceConfig?.toMap(),
      'state': ?state,
      'symptoms': ?switch (symptoms) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SymptomResponseTpuV2alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorConfig: pulumi.decodeNullableObject(
        map['acceleratorConfig'],
        AcceleratorConfigResponseTpuV2alpha1.fromMap,
      ),
      acceleratorType: pulumi.decodeOptional(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      apiVersion: pulumi.decodeOptional(map['apiVersion'], pulumi.decodeString),
      autocheckpointEnabled: pulumi.decodeOptional(
        map['autocheckpointEnabled'],
        pulumi.decodeBool,
      ),
      bootDiskConfig: pulumi.decodeNullableObject(
        map['bootDiskConfig'],
        BootDiskConfigResponse.fromMap,
      ),
      cidrBlock: pulumi.decodeOptional(map['cidrBlock'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataDisks: pulumi.decodeOptional(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          AttachedDiskResponseTpuV2alpha1.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      health: pulumi.decodeOptional(map['health'], pulumi.decodeString),
      healthDescription: pulumi.decodeOptional(
        map['healthDescription'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      multisliceNode: pulumi.decodeOptional(
        map['multisliceNode'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeNullableObject(
        map['networkConfig'],
        NetworkConfigResponseTpuV2alpha1.fromMap,
      ),
      networkEndpoints: pulumi.decodeOptional(
        map['networkEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkEndpointResponseTpuV2alpha1.fromMap,
        ),
      ),
      queuedResource: pulumi.decodeOptional(
        map['queuedResource'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeOptional(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      schedulingConfig: pulumi.decodeNullableObject(
        map['schedulingConfig'],
        SchedulingConfigResponseTpuV2alpha1.fromMap,
      ),
      serviceAccount: pulumi.decodeNullableObject(
        map['serviceAccount'],
        ServiceAccountResponseTpuV2alpha1.fromMap,
      ),
      shieldedInstanceConfig: pulumi.decodeNullableObject(
        map['shieldedInstanceConfig'],
        ShieldedInstanceConfigResponseTpuV2alpha1.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      symptoms: pulumi.decodeOptional(
        map['symptoms'],
        (value) =>
            pulumi.decodeObjectList(value, SymptomResponseTpuV2alpha1.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
