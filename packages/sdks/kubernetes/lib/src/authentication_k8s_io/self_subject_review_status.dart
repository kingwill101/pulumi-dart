// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_info.dart';

/// SelfSubjectReviewStatus is filled by the kube-apiserver and sent back to a user.
class const SelfSubjectReviewStatus({
  /// userInfo is a set of attributes belonging to the user making this request.
  final pulumi.Input<UserInfo?>? userInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userInfo':
          ?pulumi.Input.mapOptionalInputValue<UserInfo, Map<String, dynamic>>(
            userInfo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userInfo: pulumi.decodeOptionalObjectInput(
        map['userInfo'],
        UserInfo.fromMap,
      ),
    );
  }
}
