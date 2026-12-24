// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pool_start_task_user_identity_auto_user.dart';

class const GetPoolStartTaskUserIdentity({
  /// A `autoUser` block that describes the user identity under which the start task runs.
  required final pulumi.Input<List<GetPoolStartTaskUserIdentityAutoUser>>
  autoUsers,

  /// The user to use for authentication against the CIFS file system.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUsers':
          pulumi.Input.mapInputValue<
            List<GetPoolStartTaskUserIdentityAutoUser>,
            List<Map<String, dynamic>>
          >(
            autoUsers,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolStartTaskUserIdentityAutoUser,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUsers: pulumi.decodeInput(
        map['autoUsers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoolStartTaskUserIdentityAutoUser.fromMap,
        ),
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
