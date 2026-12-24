// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigKubeletConfigEvictionMinimumReclaim({
  /// Defines percentage of minimum reclaim for imagefs.available.
  required final pulumi.Input<String> imagefsAvailable,

  /// Defines percentage of minimum reclaim for imagefs.inodesFree.
  required final pulumi.Input<String> imagefsInodesFree,

  /// Defines percentage of minimum reclaim for memory.available.
  required final pulumi.Input<String> memoryAvailable,

  /// Defines percentage of minimum reclaim for nodefs.available.
  required final pulumi.Input<String> nodefsAvailable,

  /// Defines percentage of minimum reclaim for nodefs.inodesFree.
  required final pulumi.Input<String> nodefsInodesFree,

  /// Defines percentage of minimum reclaim for pid.available.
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
