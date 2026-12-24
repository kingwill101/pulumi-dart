// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_swap_status_patch.dart';

/// NodeSystemInfo is a set of ids/uuids to uniquely identify the node.
class const NodeSystemInfoPatch({
  /// The Architecture reported by the node
  final pulumi.Input<String?>? architecture,

  /// Boot ID reported by the node.
  final pulumi.Input<String?>? bootID,

  /// ContainerRuntime Version reported by the node through runtime remote API (e.g. containerd://1.4.2).
  final pulumi.Input<String?>? containerRuntimeVersion,

  /// Kernel Version reported by the node from 'uname -r' (e.g. 3.16.0-0.bpo.4-amd64).
  final pulumi.Input<String?>? kernelVersion,

  /// Deprecated: KubeProxy Version reported by the node.
  final pulumi.Input<String?>? kubeProxyVersion,

  /// Kubelet Version reported by the node.
  final pulumi.Input<String?>? kubeletVersion,

  /// MachineID reported by the node. For unique machine identification in the cluster this field is preferred. Learn more from man(5) machine-id: http://man7.org/linux/man-pages/man5/machine-id.5.html
  final pulumi.Input<String?>? machineID,

  /// The Operating System reported by the node
  final pulumi.Input<String?>? operatingSystem,

  /// OS Image reported by the node from /etc/os-release (e.g. Debian GNU/Linux 7 (wheezy)).
  final pulumi.Input<String?>? osImage,

  /// Whether the node is running in a user namespace.
  final pulumi.Input<bool?>? runningInUserNamespace,

  /// Swap Info reported by the node.
  final pulumi.Input<NodeSwapStatusPatch?>? swap,

  /// SystemUUID reported by the node. For unique machine identification MachineID is preferred. This field is specific to Red Hat hosts https://access.redhat.com/documentation/en-us/red_hat_subscription_management/1/html/rhsm/uuid
  final pulumi.Input<String?>? systemUUID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': ?architecture,
      'bootID': ?bootID,
      'containerRuntimeVersion': ?containerRuntimeVersion,
      'kernelVersion': ?kernelVersion,
      'kubeProxyVersion': ?kubeProxyVersion,
      'kubeletVersion': ?kubeletVersion,
      'machineID': ?machineID,
      'operatingSystem': ?operatingSystem,
      'osImage': ?osImage,
      'runningInUserNamespace': ?runningInUserNamespace,
      'swap':
          ?pulumi.Input.mapOptionalInputValue<
            NodeSwapStatusPatch,
            Map<String, dynamic>
          >(swap, (value) => value.toMap()),
      'systemUUID': ?systemUUID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeOptionalInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      bootID: pulumi.decodeOptionalInput(map['bootID'], pulumi.decodeString),
      containerRuntimeVersion: pulumi.decodeOptionalInput(
        map['containerRuntimeVersion'],
        pulumi.decodeString,
      ),
      kernelVersion: pulumi.decodeOptionalInput(
        map['kernelVersion'],
        pulumi.decodeString,
      ),
      kubeProxyVersion: pulumi.decodeOptionalInput(
        map['kubeProxyVersion'],
        pulumi.decodeString,
      ),
      kubeletVersion: pulumi.decodeOptionalInput(
        map['kubeletVersion'],
        pulumi.decodeString,
      ),
      machineID: pulumi.decodeOptionalInput(
        map['machineID'],
        pulumi.decodeString,
      ),
      operatingSystem: pulumi.decodeOptionalInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      osImage: pulumi.decodeOptionalInput(map['osImage'], pulumi.decodeString),
      runningInUserNamespace: pulumi.decodeOptionalInput(
        map['runningInUserNamespace'],
        pulumi.decodeBool,
      ),
      swap: pulumi.decodeOptionalObjectInput(
        map['swap'],
        NodeSwapStatusPatch.fromMap,
      ),
      systemUUID: pulumi.decodeOptionalInput(
        map['systemUUID'],
        pulumi.decodeString,
      ),
    );
  }
}
