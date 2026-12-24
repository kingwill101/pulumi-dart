// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespaced_name_response.dart';

/// A list of namespaced Kubernetes resources.
class const NamespacedNamesResponse({
  /// Optional. A list of namespaced Kubernetes resources.
  required final pulumi.Input<List<NamespacedNameResponse>> namespacedNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespacedNames':
          pulumi.Input.mapInputValue<
            List<NamespacedNameResponse>,
            List<Map<String, dynamic>>
          >(
            namespacedNames,
            (value) =>
                pulumi.Input.encodeList<
                  NamespacedNameResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespacedNames: pulumi.decodeInput(
        map['namespacedNames'],
        (value) =>
            pulumi.decodeObjectList(value, NamespacedNameResponse.fromMap),
      ),
    );
  }
}
