// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_taint.dart';

/// Collection of Kubernetes [node taints](https://kubernetes.io/docs/concepts/configuration/taint-and-toleration).
class const NodeTaints({
  /// List of node taints.
  final pulumi.Input<List<NodeTaint>?>? taints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'taints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeTaint>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) => pulumi.Input.encodeList<NodeTaint, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      taints: pulumi.decodeOptionalInput(
        map['taints'],
        (value) => pulumi.decodeObjectList(value, NodeTaint.fromMap),
      ),
    );
  }
}
