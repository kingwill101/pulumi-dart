// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_vm_accelerator_config.dart';
import 'v2_vm_data_disk.dart';
import 'v2_vm_network_config.dart';
import 'v2_vm_network_endpoint.dart';
import 'v2_vm_scheduling_config.dart';
import 'v2_vm_service_account.dart';
import 'v2_vm_shielded_instance_config.dart';
import 'v2_vm_symptom.dart';

/// Input properties used for looking up and filtering V2Vm resources.
class const V2VmState({
  /// The AccleratorConfig for the TPU Node. `acceleratorConfig` cannot be used at the same time
  /// as `acceleratorType`. If neither is specified, `acceleratorType` defaults to 'v2-8'.
  /// Structure is documented below.
  final pulumi.Input<V2VmAcceleratorConfig?>? acceleratorConfig,

  /// TPU accelerator type for the TPU. `acceleratorType` cannot be used at the same time as
  /// `acceleratorConfig`. If neither is specified, `acceleratorType` defaults to 'v2-8'.
  final pulumi.Input<String?>? acceleratorType,

  /// The API version that created this Node.
  final pulumi.Input<String?>? apiVersion,

  /// The CIDR block that the TPU node will use when selecting an IP address. This CIDR block must
  /// be a /29 block; the Compute Engine networks API forbids a smaller block, and using a larger
  /// block would be wasteful (a node can only consume one IP address). Errors will occur if the
  /// CIDR block has already been used for a currently existing TPU node, the CIDR block conflicts
  /// with any subnetworks in the user's provided network, or the provided network is peered with
  /// another network that is using that CIDR block.
  final pulumi.Input<String?>? cidrBlock,

  /// The additional data disks for the Node.
  /// Structure is documented below.
  final pulumi.Input<List<V2VmDataDisk>?>? dataDisks,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Text description of the TPU.
  final pulumi.Input<String?>? description,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// The health status of the TPU node.
  final pulumi.Input<String?>? health,

  /// If this field is populated, it contains a description of why the TPU Node is unhealthy.
  final pulumi.Input<String?>? healthDescription,

  /// Resource labels to represent user-provided metadata.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Custom metadata to apply to the TPU Node. Can set startup-script and shutdown-script.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Whether the Node belongs to a Multislice group.
  final pulumi.Input<bool?>? multisliceNode,

  /// The immutable name of the TPU.
  final pulumi.Input<String?>? name,

  /// Network configurations for the TPU node.
  /// Structure is documented below.
  final pulumi.Input<V2VmNetworkConfig?>? networkConfig,

  /// Repeated network configurations for the TPU node. This field is used to specify multiple
  /// network configs for the TPU node.
  /// Structure is documented below.
  final pulumi.Input<List<V2VmNetworkConfig>?>? networkConfigs,

  /// The network endpoints where TPU workers can be accessed and sent work. It is recommended that
  /// runtime clients of the node reach out to the 0th entry in this map first.
  /// Structure is documented below.
  final pulumi.Input<List<V2VmNetworkEndpoint>?>? networkEndpoints,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The qualified name of the QueuedResource that requested this Node.
  final pulumi.Input<String?>? queuedResource,

  /// Runtime version for the TPU.
  final pulumi.Input<String?>? runtimeVersion,

  /// The scheduling options for this node.
  /// Structure is documented below.
  final pulumi.Input<V2VmSchedulingConfig?>? schedulingConfig,

  /// The Google Cloud Platform Service Account to be used by the TPU node VMs. If None is
  /// specified, the default compute service account will be used.
  /// Structure is documented below.
  final pulumi.Input<V2VmServiceAccount?>? serviceAccount,

  /// Shielded Instance options.
  /// Structure is documented below.
  final pulumi.Input<V2VmShieldedInstanceConfig?>? shieldedInstanceConfig,

  /// The current state for the TPU Node.
  final pulumi.Input<String?>? state,

  /// The Symptoms that have occurred to the TPU Node.
  /// Structure is documented below.
  final pulumi.Input<List<V2VmSymptom>?>? symptoms,

  /// Tags to apply to the TPU Node. Tags are used to identify valid sources or targets for network firewalls.
  final pulumi.Input<List<String>?>? tags,

  /// The GCP location for the TPU. If it is not provided, the provider zone is used.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            V2VmAcceleratorConfig,
            Map<String, dynamic>
          >(acceleratorConfig, (value) => value.toMap()),
      'acceleratorType': ?acceleratorType,
      'apiVersion': ?apiVersion,
      'cidrBlock': ?cidrBlock,
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2VmDataDisk>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<V2VmDataDisk, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'health': ?health,
      'healthDescription': ?healthDescription,
      'labels': ?labels,
      'metadata': ?metadata,
      'multisliceNode': ?multisliceNode,
      'name': ?name,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            V2VmNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'networkConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2VmNetworkConfig>,
            List<Map<String, dynamic>>
          >(
            networkConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  V2VmNetworkConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2VmNetworkEndpoint>,
            List<Map<String, dynamic>>
          >(
            networkEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  V2VmNetworkEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'queuedResource': ?queuedResource,
      'runtimeVersion': ?runtimeVersion,
      'schedulingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            V2VmSchedulingConfig,
            Map<String, dynamic>
          >(schedulingConfig, (value) => value.toMap()),
      'serviceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            V2VmServiceAccount,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
      'shieldedInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            V2VmShieldedInstanceConfig,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'state': ?state,
      'symptoms':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2VmSymptom>,
            List<Map<String, dynamic>>
          >(
            symptoms,
            (value) =>
                pulumi.Input.encodeList<V2VmSymptom, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorConfig: pulumi.decodeOptionalObjectInput(
        map['acceleratorConfig'],
        V2VmAcceleratorConfig.fromMap,
      ),
      acceleratorType: pulumi.decodeOptionalInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(value, V2VmDataDisk.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      health: pulumi.decodeOptionalInput(map['health'], pulumi.decodeString),
      healthDescription: pulumi.decodeOptionalInput(
        map['healthDescription'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      multisliceNode: pulumi.decodeOptionalInput(
        map['multisliceNode'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        V2VmNetworkConfig.fromMap,
      ),
      networkConfigs: pulumi.decodeOptionalInput(
        map['networkConfigs'],
        (value) => pulumi.decodeObjectList(value, V2VmNetworkConfig.fromMap),
      ),
      networkEndpoints: pulumi.decodeOptionalInput(
        map['networkEndpoints'],
        (value) => pulumi.decodeObjectList(value, V2VmNetworkEndpoint.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      queuedResource: pulumi.decodeOptionalInput(
        map['queuedResource'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      schedulingConfig: pulumi.decodeOptionalObjectInput(
        map['schedulingConfig'],
        V2VmSchedulingConfig.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalObjectInput(
        map['serviceAccount'],
        V2VmServiceAccount.fromMap,
      ),
      shieldedInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['shieldedInstanceConfig'],
        V2VmShieldedInstanceConfig.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      symptoms: pulumi.decodeOptionalInput(
        map['symptoms'],
        (value) => pulumi.decodeObjectList(value, V2VmSymptom.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
