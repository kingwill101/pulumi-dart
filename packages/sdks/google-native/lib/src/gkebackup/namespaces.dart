// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A list of Kubernetes Namespaces
class const Namespaces({
  /// Optional. A list of Kubernetes Namespaces
  final pulumi.Input<List<String>?>? namespaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespaces': ?namespaces};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaces: pulumi.decodeOptionalInput(
        map['namespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
