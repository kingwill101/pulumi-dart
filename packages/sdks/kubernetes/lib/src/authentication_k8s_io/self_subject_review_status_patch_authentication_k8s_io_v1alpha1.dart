// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_info_patch.dart';

/// SelfSubjectReviewStatus is filled by the kube-apiserver and sent back to a user.
class const SelfSubjectReviewStatusPatchAuthenticationK8sIoV1alpha1({
  /// User attributes of the user making this request.
  final pulumi.Input<UserInfoPatch?>? userInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userInfo':
          ?pulumi.Input.mapOptionalInputValue<
            UserInfoPatch,
            Map<String, dynamic>
          >(userInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userInfo: pulumi.decodeOptionalObjectInput(
        map['userInfo'],
        UserInfoPatch.fromMap,
      ),
    );
  }
}
