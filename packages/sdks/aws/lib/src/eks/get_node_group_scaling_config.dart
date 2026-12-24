// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNodeGroupScalingConfig({
  /// Desired number of worker nodes.
  required final pulumi.Input<int> desiredSize,

  /// Maximum number of worker nodes.
  required final pulumi.Input<int> maxSize,

  /// Minimum number of instances maintained in the warm pool.
  required final pulumi.Input<int> minSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredSize': desiredSize,
      'maxSize': maxSize,
      'minSize': minSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredSize: pulumi.decodeInput(map['desiredSize'], pulumi.decodeInt),
      maxSize: pulumi.decodeInput(map['maxSize'], pulumi.decodeInt),
      minSize: pulumi.decodeInput(map['minSize'], pulumi.decodeInt),
    );
  }
}
