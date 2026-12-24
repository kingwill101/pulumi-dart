// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_definition_parameter_object_attribute.dart';

class const PipelineDefinitionParameterObject({
  /// Configuration block for attributes of the parameter object. See below
  final pulumi.Input<List<PipelineDefinitionParameterObjectAttribute>?>?
  attributes,

  /// ID of the parameter object.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineDefinitionParameterObjectAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineDefinitionParameterObjectAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineDefinitionParameterObjectAttribute.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
