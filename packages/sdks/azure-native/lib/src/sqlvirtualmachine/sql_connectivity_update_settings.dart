// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Set the access level and network port settings for SQL Server.
class const SqlConnectivityUpdateSettings({
  /// SQL Server connectivity option.
  final pulumi.Input<dynamic>? connectivityType,

  /// SQL Server port.
  final pulumi.Input<int?>? port,

  /// SQL Server sysadmin login password.
  final pulumi.Input<String?>? sqlAuthUpdatePassword,

  /// SQL Server sysadmin login to create.
  final pulumi.Input<String?>? sqlAuthUpdateUserName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectivityType': ?connectivityType,
      'port': ?port,
      'sqlAuthUpdatePassword': ?sqlAuthUpdatePassword,
      'sqlAuthUpdateUserName': ?sqlAuthUpdateUserName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectivityType: pulumi.decodeOptionalInput(
        map['connectivityType'],
        (value) => value,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      sqlAuthUpdatePassword: pulumi.decodeOptionalInput(
        map['sqlAuthUpdatePassword'],
        pulumi.decodeString,
      ),
      sqlAuthUpdateUserName: pulumi.decodeOptionalInput(
        map['sqlAuthUpdateUserName'],
        pulumi.decodeString,
      ),
    );
  }
}
