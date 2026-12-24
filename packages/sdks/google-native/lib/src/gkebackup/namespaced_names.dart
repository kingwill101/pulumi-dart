// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespaced_name.dart';

/// A list of namespaced Kubernetes resources.
class const NamespacedNames({
  /// Optional. A list of namespaced Kubernetes resources.
  final pulumi.Input<List<NamespacedName>?>? namespacedNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespacedNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespacedName>,
            List<Map<String, dynamic>>
          >(
            namespacedNames,
            (value) =>
                pulumi.Input.encodeList<NamespacedName, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespacedNames: pulumi.decodeOptionalInput(
        map['namespacedNames'],
        (value) => pulumi.decodeObjectList(value, NamespacedName.fromMap),
      ),
    );
  }
}
