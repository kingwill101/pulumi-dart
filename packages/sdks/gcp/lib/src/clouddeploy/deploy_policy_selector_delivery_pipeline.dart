// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeployPolicySelectorDeliveryPipeline({
  /// ID of the DeliveryPipeline. The value of this field could be one of the following:
  /// - The last segment of a pipeline name
  /// - "*", all delivery pipelines in a location
  final pulumi.Input<String?>? id,

  /// DeliveryPipeline labels.
  final pulumi.Input<Map<String, String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'labels': ?labels};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
