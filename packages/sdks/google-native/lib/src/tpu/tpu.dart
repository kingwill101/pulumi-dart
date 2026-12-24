// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_spec.dart';

/// Details of the TPU resource(s) being requested.
class const Tpu({
  /// The TPU node(s) being requested.
  final pulumi.Input<List<NodeSpec>?>? nodeSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeSpec':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeSpec>,
            List<Map<String, dynamic>>
          >(
            nodeSpec,
            (value) => pulumi.Input.encodeList<NodeSpec, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeSpec: pulumi.decodeOptionalInput(
        map['nodeSpec'],
        (value) => pulumi.decodeObjectList(value, NodeSpec.fromMap),
      ),
    );
  }
}
