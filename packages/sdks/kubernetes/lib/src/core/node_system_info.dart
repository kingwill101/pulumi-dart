// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_swap_status.dart';

/// NodeSystemInfo is a set of ids/uuids to uniquely identify the node.
class const NodeSystemInfo({
  /// The Architecture reported by the node
  required final pulumi.Input<String> architecture,

  /// Boot ID reported by the node.
  required final pulumi.Input<String> bootID,

  /// ContainerRuntime Version reported by the node through runtime remote API (e.g. containerd://1.4.2).
  required final pulumi.Input<String> containerRuntimeVersion,

  /// Kernel Version reported by the node from 'uname -r' (e.g. 3.16.0-0.bpo.4-amd64).
  required final pulumi.Input<String> kernelVersion,

  /// Deprecated: KubeProxy Version reported by the node.
  required final pulumi.Input<String> kubeProxyVersion,

  /// Kubelet Version reported by the node.
  required final pulumi.Input<String> kubeletVersion,

  /// MachineID reported by the node. For unique machine identification in the cluster this field is preferred. Learn more from man(5) machine-id: http://man7.org/linux/man-pages/man5/machine-id.5.html
  required final pulumi.Input<String> machineID,

  /// The Operating System reported by the node
  required final pulumi.Input<String> operatingSystem,

  /// OS Image reported by the node from /etc/os-release (e.g. Debian GNU/Linux 7 (wheezy)).
  required final pulumi.Input<String> osImage,

  /// Whether the node is running in a user namespace.
  final pulumi.Input<bool?>? runningInUserNamespace,

  /// Swap Info reported by the node.
  final pulumi.Input<NodeSwapStatus?>? swap,

  /// SystemUUID reported by the node. For unique machine identification MachineID is preferred. This field is specific to Red Hat hosts https://access.redhat.com/documentation/en-us/red_hat_subscription_management/1/html/rhsm/uuid
  required final pulumi.Input<String> systemUUID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'bootID': bootID,
      'containerRuntimeVersion': containerRuntimeVersion,
      'kernelVersion': kernelVersion,
      'kubeProxyVersion': kubeProxyVersion,
      'kubeletVersion': kubeletVersion,
      'machineID': machineID,
      'operatingSystem': operatingSystem,
      'osImage': osImage,
      'runningInUserNamespace': ?runningInUserNamespace,
      'swap':
          ?pulumi.Input.mapOptionalInputValue<
            NodeSwapStatus,
            Map<String, dynamic>
          >(swap, (value) => value.toMap()),
      'systemUUID': systemUUID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      bootID: pulumi.decodeInput(map['bootID'], pulumi.decodeString),
      containerRuntimeVersion: pulumi.decodeInput(
        map['containerRuntimeVersion'],
        pulumi.decodeString,
      ),
      kernelVersion: pulumi.decodeInput(
        map['kernelVersion'],
        pulumi.decodeString,
      ),
      kubeProxyVersion: pulumi.decodeInput(
        map['kubeProxyVersion'],
        pulumi.decodeString,
      ),
      kubeletVersion: pulumi.decodeInput(
        map['kubeletVersion'],
        pulumi.decodeString,
      ),
      machineID: pulumi.decodeInput(map['machineID'], pulumi.decodeString),
      operatingSystem: pulumi.decodeInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      osImage: pulumi.decodeInput(map['osImage'], pulumi.decodeString),
      runningInUserNamespace: pulumi.decodeOptionalInput(
        map['runningInUserNamespace'],
        pulumi.decodeBool,
      ),
      swap: pulumi.decodeOptionalObjectInput(
        map['swap'],
        NodeSwapStatus.fromMap,
      ),
      systemUUID: pulumi.decodeInput(map['systemUUID'], pulumi.decodeString),
    );
  }
}
