// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_definition_parameter_object.dart';
import 'get_pipeline_definition_parameter_value.dart';
import 'get_pipeline_definition_pipeline_object.dart';

/// Result data returned by getPipelineDefinition.
class const GetPipelineDefinitionResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Parameter objects used in the pipeline definition. See below
  final List<GetPipelineDefinitionParameterObject>? parameterObjects,

  /// Parameter values used in the pipeline definition. See below
  final List<GetPipelineDefinitionParameterValue>? parameterValues,
  final String? pipelineId,

  /// Objects defined in the pipeline. See below
  final List<GetPipelineDefinitionPipelineObject>? pipelineObjects,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'parameterObjects': ?switch (parameterObjects) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPipelineDefinitionParameterObject,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'parameterValues': ?switch (parameterValues) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPipelineDefinitionParameterValue,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pipelineId': ?pipelineId,
      'pipelineObjects': ?switch (pipelineObjects) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPipelineDefinitionPipelineObject,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parameterObjects: pulumi.decodeOptional(
        map['parameterObjects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPipelineDefinitionParameterObject.fromMap,
        ),
      ),
      parameterValues: pulumi.decodeOptional(
        map['parameterValues'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPipelineDefinitionParameterValue.fromMap,
        ),
      ),
      pipelineId: pulumi.decodeOptional(map['pipelineId'], pulumi.decodeString),
      pipelineObjects: pulumi.decodeOptional(
        map['pipelineObjects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPipelineDefinitionPipelineObject.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
