// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_response.dart';

/// A connection resource id in addition to all child flow resources under this connection.
class const ListFlowsByPipelineConnectionResponse({
  /// List of flows associated with the connection.
  final pulumi.Input<List<FlowResponse>?>? flows,

  /// ID of the connection.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flows':
          ?pulumi.Input.mapOptionalInputValue<
            List<FlowResponse>,
            List<Map<String, dynamic>>
          >(
            flows,
            (value) =>
                pulumi.Input.encodeList<FlowResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flows: pulumi.decodeOptionalInput(
        map['flows'],
        (value) => pulumi.decodeObjectList(value, FlowResponse.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
