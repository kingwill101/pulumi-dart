// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespace_condition.dart';

/// NamespaceStatus is information about the current status of a Namespace.
class const NamespaceStatus({
  /// Represents the latest available observations of a namespace's current state.
  final pulumi.Input<List<NamespaceCondition>?>? conditions,

  /// Phase is the current lifecycle phase of the namespace. More info: https://kubernetes.io/docs/tasks/administer-cluster/namespaces/
  final pulumi.Input<String?>? phase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'phase': ?phase,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, NamespaceCondition.fromMap),
      ),
      phase: pulumi.decodeOptionalInput(map['phase'], pulumi.decodeString),
    );
  }
}
