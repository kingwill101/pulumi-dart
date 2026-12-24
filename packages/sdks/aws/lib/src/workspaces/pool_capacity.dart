// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolCapacity({
  /// Desired number of user sessions for the WorkSpaces Pool.
  required final pulumi.Input<int> desiredUserSessions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'desiredUserSessions': desiredUserSessions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredUserSessions: pulumi.decodeInput(
        map['desiredUserSessions'],
        pulumi.decodeInt,
      ),
    );
  }
}
