// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_default_tags_get_default_tags_args_doc}
/// Arguments for getDefaultTags.
/// {@endtemplate}
/// {@macro pulumi_index_get_default_tags_get_default_tags_args_doc}
class const GetDefaultTagsArgs({final pulumi.Input<String?>? id}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString));
  }
}
