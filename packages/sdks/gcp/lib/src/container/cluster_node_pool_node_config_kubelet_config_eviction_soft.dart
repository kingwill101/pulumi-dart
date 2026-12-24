// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNodeConfigKubeletConfigEvictionSoft({
  /// Defines percentage of soft eviction threshold for imagefs.available. The value must be a percentage between `15%` and `50%`, such as `"20%"`.
  final pulumi.Input<String?>? imagefsAvailable,

  /// Defines percentage of soft eviction threshold for imagefs.inodesFree. The value must be a percentage between `5%` and `50%`, such as `"20%"`.
  final pulumi.Input<String?>? imagefsInodesFree,

  /// Defines quantity of soft eviction threshold for memory.available. The value must be a quantity, such as `"100Mi"`. The value must be greater than or equal to the GKE default hard eviction threshold of `"100Mi"` and less than 50% of machine memory.
  final pulumi.Input<String?>? memoryAvailable,

  /// Defines percentage of soft eviction threshold for nodefs.available. The value must be a percentage between `10%` and `50%`, such as `"20%"`.
  final pulumi.Input<String?>? nodefsAvailable,

  /// Defines percentage of soft eviction threshold for nodefs.inodesFree. The value must be a percentage between `5%` and `50%`, such as `"20%"`.
  final pulumi.Input<String?>? nodefsInodesFree,

  /// Defines percentage of soft eviction threshold for pid.available. The value must be a percentage between `10%` and `50%`, such as `"20%"`.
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
