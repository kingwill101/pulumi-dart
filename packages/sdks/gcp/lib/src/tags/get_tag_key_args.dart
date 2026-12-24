// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_tags_get_tag_key_get_tag_key_args_doc}
/// Arguments for getTagKey.
/// {@endtemplate}
/// {@macro pulumi_tags_get_tag_key_get_tag_key_args_doc}
class const GetTagKeyArgs({
  /// The resource name of the parent organization or project. It can be in format `organizations/{org_id}` or `projects/{project_id_or_number}`.
  required final pulumi.Input<String> parent,

  /// The tag key's short_name.
  required final pulumi.Input<String> shortName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parent': parent, 'shortName': shortName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      shortName: pulumi.decodeInput(map['shortName'], pulumi.decodeString),
    );
  }
}
