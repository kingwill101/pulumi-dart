// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FargateProfileSelector({
  /// Key-value map of Kubernetes labels for selection.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Kubernetes namespace for selection.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labels': ?labels, 'namespace': namespace};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
    );
  }
}
