// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'persistence_configurations_response.dart';
import 'pipeline_response.dart';

/// Service Info.
class const ServiceResponse({
  /// Persistence options to all pipelines in the instance.
  final pulumi.Input<PersistenceConfigurationsResponse?>? persistence,

  /// Pipelines belonging to a given pipeline group.
  required final pulumi.Input<List<PipelineResponse>> pipelines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'persistence':
          ?pulumi.Input.mapOptionalInputValue<
            PersistenceConfigurationsResponse,
            Map<String, dynamic>
          >(persistence, (value) => value.toMap()),
      'pipelines':
          pulumi.Input.mapInputValue<
            List<PipelineResponse>,
            List<Map<String, dynamic>>
          >(
            pipelines,
            (value) =>
                pulumi.Input.encodeList<PipelineResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      persistence: pulumi.decodeOptionalObjectInput(
        map['persistence'],
        PersistenceConfigurationsResponse.fromMap,
      ),
      pipelines: pulumi.decodeInput(
        map['pipelines'],
        (value) => pulumi.decodeObjectList(value, PipelineResponse.fromMap),
      ),
    );
  }
}
