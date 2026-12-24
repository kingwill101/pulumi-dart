// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserSqlServerUserDetail({
  /// (read only) If the user has been disabled.
  final pulumi.Input<bool?>? disabled,

  /// (read only) The server roles for this user in the database.
  final pulumi.Input<List<String>?>? serverRoles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'serverRoles': ?serverRoles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      serverRoles: pulumi.decodeOptionalInput(
        map['serverRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
