// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NodePool properties
class NodePoolPropertiesResponse {
  /// The maximum number of nodes.
  final pulumi.Input<int> maxNodeCount;

  /// The minimum number of nodes.
  final pulumi.Input<int?>? minNodeCount;

  /// The status of the last operation.
  final pulumi.Input<String> provisioningState;

  /// The Virtual Machine Scale Set priority. If not specified, the default is 'Regular'.
  final pulumi.Input<String?>? scaleSetPriority;

  /// The node pool subnet.
  final pulumi.Input<String> subnetId;

  /// The size of the underlying Azure VM.
  final pulumi.Input<String> vmSize;

  /// Creates a new [NodePoolPropertiesResponse].
  /// [maxNodeCount] The maximum number of nodes.
  /// [minNodeCount] The minimum number of nodes.
  /// [provisioningState] The status of the last operation.
  /// [scaleSetPriority] The Virtual Machine Scale Set priority. If not specified, the default is 'Regular'.
  /// [subnetId] The node pool subnet.
  /// [vmSize] The size of the underlying Azure VM.
  new({
    required this.maxNodeCount,
    pulumi.Input<int?>? minNodeCount,
    required this.provisioningState,
    pulumi.Input<String?>? scaleSetPriority,
    required this.subnetId,
    required this.vmSize,
  }) : minNodeCount = minNodeCount ?? pulumi.Input.fromValue(0),
       scaleSetPriority = scaleSetPriority ?? pulumi.Input.fromValue('Regular');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodeCount': maxNodeCount,
      'minNodeCount': ?minNodeCount,
      'provisioningState': provisioningState,
      'scaleSetPriority': ?scaleSetPriority,
      'subnetId': subnetId,
      'vmSize': vmSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodeCount: pulumi.decodeInput(map['maxNodeCount'], pulumi.decodeInt),
      minNodeCount: pulumi.decodeOptionalInput(
        map['minNodeCount'],
        pulumi.decodeInt,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scaleSetPriority: pulumi.decodeOptionalInput(
        map['scaleSetPriority'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      vmSize: pulumi.decodeInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
