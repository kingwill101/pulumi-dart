// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigKubeletConfigEvictionSoftGracePeriod({
  /// Defines grace period for the imagefs.available soft eviction threshold
  required final pulumi.Input<String> imagefsAvailable,

  /// Defines grace period for the imagefs.inodesFree soft eviction threshold.
  required final pulumi.Input<String> imagefsInodesFree,

  /// Defines grace period for the memory.available soft eviction threshold.
  required final pulumi.Input<String> memoryAvailable,

  /// Defines grace period for the nodefs.available soft eviction threshold.
  required final pulumi.Input<String> nodefsAvailable,

  /// Defines grace period for the nodefs.inodesFree soft eviction threshold.
  required final pulumi.Input<String> nodefsInodesFree,

  /// Defines grace period for the pid.available soft eviction threshold.
  required final pulumi.Input<String> pidAvailable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imagefsAvailable': imagefsAvailable,
      'imagefsInodesFree': imagefsInodesFree,
      'memoryAvailable': memoryAvailable,
      'nodefsAvailable': nodefsAvailable,
      'nodefsInodesFree': nodefsInodesFree,
      'pidAvailable': pidAvailable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imagefsAvailable: pulumi.decodeInput(
        map['imagefsAvailable'],
        pulumi.decodeString,
      ),
      imagefsInodesFree: pulumi.decodeInput(
        map['imagefsInodesFree'],
        pulumi.decodeString,
      ),
      memoryAvailable: pulumi.decodeInput(
        map['memoryAvailable'],
        pulumi.decodeString,
      ),
      nodefsAvailable: pulumi.decodeInput(
        map['nodefsAvailable'],
        pulumi.decodeString,
      ),
      nodefsInodesFree: pulumi.decodeInput(
        map['nodefsInodesFree'],
        pulumi.decodeString,
      ),
      pidAvailable: pulumi.decodeInput(
        map['pidAvailable'],
        pulumi.decodeString,
      ),
    );
  }
}
