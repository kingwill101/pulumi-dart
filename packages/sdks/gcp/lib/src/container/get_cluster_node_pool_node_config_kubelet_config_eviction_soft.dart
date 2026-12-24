// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigKubeletConfigEvictionSoft({
  /// Defines percentage of soft eviction threshold for imagefs.available.
  required final pulumi.Input<String> imagefsAvailable,

  /// Defines percentage of soft eviction threshold for imagefs.inodesFree.
  required final pulumi.Input<String> imagefsInodesFree,

  /// Defines quantity of soft eviction threshold for memory.available.
  required final pulumi.Input<String> memoryAvailable,

  /// Defines percentage of soft eviction threshold for nodefs.available.
  required final pulumi.Input<String> nodefsAvailable,

  /// Defines percentage of soft eviction threshold for nodefs.inodesFree.
  required final pulumi.Input<String> nodefsInodesFree,

  /// Defines percentage of soft eviction threshold for pid.available.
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
