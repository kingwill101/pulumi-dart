// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_definition_pipeline_object_field.dart';

class const GetPipelineDefinitionPipelineObject({
  /// Key-value pairs that define the properties of the object. See below
  final pulumi.Input<List<GetPipelineDefinitionPipelineObjectField>?>? fields,

  /// ID of the object.
  required final pulumi.Input<String> id,

  /// ARN of the storage connector.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetPipelineDefinitionPipelineObjectField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  GetPipelineDefinitionPipelineObjectField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPipelineDefinitionPipelineObjectField.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
