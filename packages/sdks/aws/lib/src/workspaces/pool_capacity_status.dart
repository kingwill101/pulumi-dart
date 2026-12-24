// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolCapacityStatus({
  /// Number of user sessions that are currently being used for WorkSpaces in the pool.
  required final pulumi.Input<int> activeUserSessions,

  /// Number of user sessions currently being used for WorkSpaces in the pool.
  required final pulumi.Input<int> actualUserSessions,

  /// Number of user sessions available for WorkSpaces in the pool.
  required final pulumi.Input<int> availableUserSessions,

  /// Number of user sessions required for WorkSpaces in the pool.
  required final pulumi.Input<int> desiredUserSessions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeUserSessions': activeUserSessions,
      'actualUserSessions': actualUserSessions,
      'availableUserSessions': availableUserSessions,
      'desiredUserSessions': desiredUserSessions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeUserSessions: pulumi.decodeInput(
        map['activeUserSessions'],
        pulumi.decodeInt,
      ),
      actualUserSessions: pulumi.decodeInput(
        map['actualUserSessions'],
        pulumi.decodeInt,
      ),
      availableUserSessions: pulumi.decodeInput(
        map['availableUserSessions'],
        pulumi.decodeInt,
      ),
      desiredUserSessions: pulumi.decodeInput(
        map['desiredUserSessions'],
        pulumi.decodeInt,
      ),
    );
  }
}
