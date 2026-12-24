// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_definition_parameter_object_attribute.dart';

class const GetPipelineDefinitionParameterObject({
  required final pulumi.Input<
    List<GetPipelineDefinitionParameterObjectAttribute>
  >
  attributes,

  /// ID of the object.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          pulumi.Input.mapInputValue<
            List<GetPipelineDefinitionParameterObjectAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  GetPipelineDefinitionParameterObjectAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPipelineDefinitionParameterObjectAttribute.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
