// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NamespaceSpec describes the attributes on a Namespace.
class const NamespaceSpecPatch({
  /// Finalizers is an opaque list of values that must be empty to permanently remove object from storage. More info: https://kubernetes.io/docs/tasks/administer-cluster/namespaces/
  final pulumi.Input<List<String>?>? finalizers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'finalizers': ?finalizers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      finalizers: pulumi.decodeOptionalInput(
        map['finalizers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
