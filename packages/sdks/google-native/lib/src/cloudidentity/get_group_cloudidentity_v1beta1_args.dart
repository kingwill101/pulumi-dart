// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudidentity_v1beta1_get_group_cloudidentity_v1beta1_args_doc}
/// Arguments for getGroup.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_v1beta1_get_group_cloudidentity_v1beta1_args_doc}
class const GetGroupCloudidentityV1beta1Args({
  required final pulumi.Input<String> groupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupId': groupId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
    );
  }
}
