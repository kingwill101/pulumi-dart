// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_tags_get_tag_value_get_tag_value_args_doc}
/// Arguments for getTagValue.
/// {@endtemplate}
/// {@macro pulumi_tags_get_tag_value_get_tag_value_args_doc}
class const GetTagValueArgs({
  /// The resource name of the parent tagKey in format `tagKey/{name}`.
  required final pulumi.Input<String> parent,

  /// The tag value's short_name.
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
