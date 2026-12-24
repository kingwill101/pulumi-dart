// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiFeatureStoreOnlineServingConfigScaling({
  /// The maximum number of nodes to scale up to. Must be greater than minNodeCount, and less than or equal to 10 times of 'minNodeCount'.
  required final pulumi.Input<int> maxNodeCount,

  /// The minimum number of nodes to scale down to. Must be greater than or equal to 1.
  required final pulumi.Input<int> minNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodeCount': maxNodeCount,
      'minNodeCount': minNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodeCount: pulumi.decodeInput(map['maxNodeCount'], pulumi.decodeInt),
      minNodeCount: pulumi.decodeInput(map['minNodeCount'], pulumi.decodeInt),
    );
  }
}
