// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options for manually scaling a model.
class const GoogleCloudMlV1ManualScaling({
  /// The number of nodes to allocate for this model. These nodes are always up, starting from the time the model is deployed, so the cost of operating this model will be proportional to `nodes` * number of hours since last billing cycle plus the cost for each prediction performed.
  final pulumi.Input<int?>? nodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodes': ?nodes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodes: pulumi.decodeOptionalInput(map['nodes'], pulumi.decodeInt),
    );
  }
}
