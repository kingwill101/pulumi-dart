// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_field.dart';

/// {@template pulumi_datacatalog_tag_tag_args_doc}
/// The set of arguments for Tag.
/// {@endtemplate}
/// {@macro pulumi_datacatalog_tag_tag_args_doc}
class const TagArgs({
  /// Resources like Entry can have schemas associated with them. This scope allows users to attach tags to an
  /// individual column based on that schema.
  /// For attaching a tag to a nested column, use `.` to separate the column names. Example:
  /// `outer_column.inner_column`
  final pulumi.Input<String?>? column,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// This maps the ID of a tag field to the value of and additional information about that field.
  /// Valid field IDs are defined by the tag's template. A tag must have at least 1 field and at most 500 fields.
  /// Structure is documented below.
  required final pulumi.Input<List<TagField>> fields,

  /// The name of the parent this tag is attached to. This can be the name of an entry or an entry group. If an entry group, the tag will be attached to
  /// all entries in that group.
  final pulumi.Input<String?>? parent,

  /// The resource name of the tag template that this tag uses. Example:
  /// projects/{project_id}/locations/{location}/tagTemplates/{tagTemplateId}
  /// This field cannot be modified after creation.
  required final pulumi.Input<String> template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'column': ?column,
      'deletionPolicy': ?deletionPolicy,
      'fields':
          pulumi
              .Input.mapInputValue<List<TagField>, List<Map<String, dynamic>>>(
            fields,
            (value) => pulumi.Input.encodeList<TagField, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'parent': ?parent,
      'template': template,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeOptionalInput(map['column'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(value, TagField.fromMap),
      ),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      template: pulumi.decodeInput(map['template'], pulumi.decodeString),
    );
  }
}
