// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudresourcemanager_v3_get_tag_key_args_doc}
/// Arguments for getTagKey.
/// {@endtemplate}
/// {@macro pulumi_cloudresourcemanager_v3_get_tag_key_args_doc}
class const GetTagKeyArgs({required final pulumi.Input<String> tagKeyId}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tagKeyId': tagKeyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tagKeyId: pulumi.decodeInput(map['tagKeyId'], pulumi.decodeString),
    );
  }
}
