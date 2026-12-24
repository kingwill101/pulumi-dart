// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RolloutSequenceIgnoredClustersSelector({
  /// The label selector must be a valid CEL (Common Expression Language) expression which
  /// evaluates resource.labels.
  required final pulumi.Input<String> labelSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labelSelector': labelSelector};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelSelector: pulumi.decodeInput(
        map['labelSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
