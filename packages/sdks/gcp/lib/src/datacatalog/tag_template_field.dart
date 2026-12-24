// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_template_field_type.dart';

class const TagTemplateField({
  /// A description for this field.
  final pulumi.Input<String?>? description,

  /// The display name for this field.
  final pulumi.Input<String?>? displayName,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> fieldId,

  /// Whether this is a required field. Defaults to false.
  final pulumi.Input<bool?>? isRequired,

  /// (Output)
  /// The resource name of the tag template field in URL format. Example: projects/{project_id}/locations/{location}/tagTemplates/{tagTemplateId}/fields/{field}
  final pulumi.Input<String?>? name,

  /// The order of this field with respect to other fields in this tag template.
  /// A higher value indicates a more important field. The value can be negative.
  /// Multiple fields can have the same order, and field orders within a tag do not have to be sequential.
  final pulumi.Input<int?>? order,

  /// The type of value this tag field can contain.
  /// Structure is documented below.
  required final pulumi.Input<TagTemplateFieldType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'fieldId': fieldId,
      'isRequired': ?isRequired,
      'name': ?name,
      'order': ?order,
      'type':
          pulumi.Input.mapInputValue<
            TagTemplateFieldType,
            Map<String, dynamic>
          >(type, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      fieldId: pulumi.decodeInput(map['fieldId'], pulumi.decodeString),
      isRequired: pulumi.decodeOptionalInput(
        map['isRequired'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      type: pulumi.decodeObjectInput(map['type'], TagTemplateFieldType.fromMap),
    );
  }
}
