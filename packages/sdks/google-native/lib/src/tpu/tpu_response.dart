// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_spec_response.dart';

/// Details of the TPU resource(s) being requested.
class const TpuResponse({
  /// The TPU node(s) being requested.
  required final pulumi.Input<List<NodeSpecResponse>> nodeSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeSpec':
          pulumi.Input.mapInputValue<
            List<NodeSpecResponse>,
            List<Map<String, dynamic>>
          >(
            nodeSpec,
            (value) =>
                pulumi.Input.encodeList<NodeSpecResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeSpec: pulumi.decodeInput(
        map['nodeSpec'],
        (value) => pulumi.decodeObjectList(value, NodeSpecResponse.fromMap),
      ),
    );
  }
}
