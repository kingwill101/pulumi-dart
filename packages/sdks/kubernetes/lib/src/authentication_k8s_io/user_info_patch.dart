// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// UserInfo holds the information about the user needed to implement the user.Info interface.
class const UserInfoPatch({
  /// extra is any additional information provided by the authenticator.
  final pulumi.Input<Map<String, List<String>>?>? extra,

  /// groups is the names of groups this user is a part of.
  final pulumi.Input<List<String>?>? groups,

  /// uid is a unique value that identifies this user across time. If this user is deleted and another user by the same name is added, they will have different UIDs.
  final pulumi.Input<String?>? uid,

  /// username is the name that uniquely identifies this user among all active users.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extra': ?extra,
      'groups': ?groups,
      'uid': ?uid,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extra: pulumi.decodeOptionalInput(
        map['extra'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
