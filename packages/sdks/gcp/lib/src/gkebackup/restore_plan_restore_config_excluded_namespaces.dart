// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestorePlanRestoreConfigExcludedNamespaces({
  /// A list of Kubernetes Namespaces.
  required final pulumi.Input<List<String>> namespaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespaces': namespaces};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaces: pulumi.decodeInput(
        map['namespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
