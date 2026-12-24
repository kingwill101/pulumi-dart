// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Sql Server user on the Cloud SQL instance.
class const SqlServerUserDetailsResponseSqladminV1beta4({
  /// If the user has been disabled
  required final pulumi.Input<bool> disabled,

  /// The server roles for this user
  required final pulumi.Input<List<String>> serverRoles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disabled': disabled, 'serverRoles': serverRoles};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      serverRoles: pulumi.decodeInput(
        map['serverRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
