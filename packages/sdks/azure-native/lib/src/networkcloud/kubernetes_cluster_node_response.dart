// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_label_response.dart';
import 'network_attachment_response.dart';

class const KubernetesClusterNodeResponse({
  /// The resource ID of the agent pool that this node belongs to. This value is not represented on control plane nodes.
  required final pulumi.Input<String> agentPoolId,

  /// The availability zone this node is running within.
  required final pulumi.Input<String> availabilityZone,

  /// The resource ID of the bare metal machine that hosts this node.
  required final pulumi.Input<String> bareMetalMachineId,

  /// The number of CPU cores configured for this node, derived from the VM SKU specified.
  required final pulumi.Input<double> cpuCores,

  /// The detailed state of this node.
  required final pulumi.Input<String> detailedStatus,

  /// The descriptive message about the current detailed status.
  required final pulumi.Input<String> detailedStatusMessage,

  /// The size of the disk configured for this node. Allocations are measured in gibibytes.
  required final pulumi.Input<double> diskSizeGB,

  /// The machine image used to deploy this node.
  required final pulumi.Input<String> image,

  /// The currently running version of Kubernetes and bundled features running on this node.
  required final pulumi.Input<String> kubernetesVersion,

  /// The list of labels on this node that have been assigned to the agent pool containing this node.
  required final pulumi.Input<List<KubernetesLabelResponse>> labels,

  /// The amount of memory configured for this node, derived from the vm SKU specified. Allocations are measured in gibibytes.
  required final pulumi.Input<double> memorySizeGB,

  /// The mode of the agent pool containing this node. Not applicable for control plane nodes.
  required final pulumi.Input<String> mode,

  /// The name of this node, as realized in the Kubernetes cluster.
  required final pulumi.Input<String> name,

  /// The NetworkAttachments made to this node.
  required final pulumi.Input<List<NetworkAttachmentResponse>>
  networkAttachments,

  /// The power state of this node.
  required final pulumi.Input<String> powerState,

  /// The role of this node in the cluster.
  required final pulumi.Input<String> role,

  /// The list of taints that have been assigned to the agent pool containing this node.
  required final pulumi.Input<List<KubernetesLabelResponse>> taints,

  /// The VM SKU name that was used to create this cluster node.
  required final pulumi.Input<String> vmSkuName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPoolId': agentPoolId,
      'availabilityZone': availabilityZone,
      'bareMetalMachineId': bareMetalMachineId,
      'cpuCores': cpuCores,
      'detailedStatus': detailedStatus,
      'detailedStatusMessage': detailedStatusMessage,
      'diskSizeGB': diskSizeGB,
      'image': image,
      'kubernetesVersion': kubernetesVersion,
      'labels':
          pulumi.Input.mapInputValue<
            List<KubernetesLabelResponse>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesLabelResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memorySizeGB': memorySizeGB,
      'mode': mode,
      'name': name,
      'networkAttachments':
          pulumi.Input.mapInputValue<
            List<NetworkAttachmentResponse>,
            List<Map<String, dynamic>>
          >(
            networkAttachments,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkAttachmentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'powerState': powerState,
      'role': role,
      'taints':
          pulumi.Input.mapInputValue<
            List<KubernetesLabelResponse>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesLabelResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmSkuName': vmSkuName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPoolId: pulumi.decodeInput(map['agentPoolId'], pulumi.decodeString),
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      bareMetalMachineId: pulumi.decodeInput(
        map['bareMetalMachineId'],
        pulumi.decodeString,
      ),
      cpuCores: pulumi.decodeInput(map['cpuCores'], pulumi.decodeNumber),
      detailedStatus: pulumi.decodeInput(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      detailedStatusMessage: pulumi.decodeInput(
        map['detailedStatusMessage'],
        pulumi.decodeString,
      ),
      diskSizeGB: pulumi.decodeInput(map['diskSizeGB'], pulumi.decodeNumber),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      kubernetesVersion: pulumi.decodeInput(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) =>
            pulumi.decodeObjectList(value, KubernetesLabelResponse.fromMap),
      ),
      memorySizeGB: pulumi.decodeInput(
        map['memorySizeGB'],
        pulumi.decodeNumber,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkAttachments: pulumi.decodeInput(
        map['networkAttachments'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkAttachmentResponse.fromMap),
      ),
      powerState: pulumi.decodeInput(map['powerState'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      taints: pulumi.decodeInput(
        map['taints'],
        (value) =>
            pulumi.decodeObjectList(value, KubernetesLabelResponse.fromMap),
      ),
      vmSkuName: pulumi.decodeInput(map['vmSkuName'], pulumi.decodeString),
    );
  }
}
