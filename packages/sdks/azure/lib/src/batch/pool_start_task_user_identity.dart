// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_start_task_user_identity_auto_user.dart';

class const PoolStartTaskUserIdentity({
  /// A `autoUser` block that describes the user identity under which the start task runs as defined below.
  ///
  /// &gt; **Note:** `userName` and `autoUser` blocks cannot be used both at the same time, but you need to define one or the other.
  final pulumi.Input<PoolStartTaskUserIdentityAutoUser?>? autoUser,

  /// The username to be used by the Batch pool start task.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUser':
          ?pulumi.Input.mapOptionalInputValue<
            PoolStartTaskUserIdentityAutoUser,
            Map<String, dynamic>
          >(autoUser, (value) => value.toMap()),
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUser: pulumi.decodeOptionalObjectInput(
        map['autoUser'],
        PoolStartTaskUserIdentityAutoUser.fromMap,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
