// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_tags_get_tag_values_get_tag_values_args_doc}
/// Arguments for getTagValues.
/// {@endtemplate}
/// {@macro pulumi_tags_get_tag_values_get_tag_values_args_doc}
class const GetTagValuesArgs({
  /// The resource name of the parent tagKey in format `tagKey/{name}`.
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parent': parent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(parent: pulumi.decodeInput(map['parent'], pulumi.decodeString));
  }
}
