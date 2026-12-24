// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'list_flows_by_pipeline_connection_response.dart';

/// Result data returned by listListFlowsByPipeline.
class const ListListFlowsByPipelineResult({
  /// List flows by pipeline result by connection
  final List<ListFlowsByPipelineConnectionResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ListFlowsByPipelineConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          ListFlowsByPipelineConnectionResponse.fromMap,
        ),
      ),
    );
  }
}
