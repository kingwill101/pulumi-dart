// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNodeConfigKubeletConfigEvictionSoftGracePeriod({
  /// Defines grace period for the imagefs.available soft eviction threshold. The value must be a positive duration string no more than `"5m"`.
  final pulumi.Input<String?>? imagefsAvailable,

  /// Defines grace period for the imagefs.inodesFree soft eviction threshold. The value must be a positive duration string no more than `"5m"`.
  final pulumi.Input<String?>? imagefsInodesFree,

  /// Defines grace period for the memory.available soft eviction threshold. The value must be a positive duration string no more than `"5m"`, such as `"30s"`, `"1m30s"`, `"2.5m"`. Valid time units are "ns", "us" (or "µs"), "ms", "s", "m", "h".
  final pulumi.Input<String?>? memoryAvailable,

  /// Defines grace period for the nodefs.available soft eviction threshold. The value must be a positive duration string no more than `"5m"`.
  final pulumi.Input<String?>? nodefsAvailable,

  /// Defines grace period for the nodefs.inodesFree soft eviction threshold. The value must be a positive duration string no more than `"5m"`.
  final pulumi.Input<String?>? nodefsInodesFree,

  /// Defines grace period for the pid.available soft eviction threshold. The value must be a positive duration string no more than `"5m"`.
  final pulumi.Input<String?>? pidAvailable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imagefsAvailable': ?imagefsAvailable,
      'imagefsInodesFree': ?imagefsInodesFree,
      'memoryAvailable': ?memoryAvailable,
      'nodefsAvailable': ?nodefsAvailable,
      'nodefsInodesFree': ?nodefsInodesFree,
      'pidAvailable': ?pidAvailable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imagefsAvailable: pulumi.decodeOptionalInput(
        map['imagefsAvailable'],
        pulumi.decodeString,
      ),
      imagefsInodesFree: pulumi.decodeOptionalInput(
        map['imagefsInodesFree'],
        pulumi.decodeString,
      ),
      memoryAvailable: pulumi.decodeOptionalInput(
        map['memoryAvailable'],
        pulumi.decodeString,
      ),
      nodefsAvailable: pulumi.decodeOptionalInput(
        map['nodefsAvailable'],
        pulumi.decodeString,
      ),
      nodefsInodesFree: pulumi.decodeOptionalInput(
        map['nodefsInodesFree'],
        pulumi.decodeString,
      ),
      pidAvailable: pulumi.decodeOptionalInput(
        map['pidAvailable'],
        pulumi.decodeString,
      ),
    );
  }
}
