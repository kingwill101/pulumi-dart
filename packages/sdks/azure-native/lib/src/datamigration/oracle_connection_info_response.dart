// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information for connecting to Oracle server
class const OracleConnectionInfoResponse({
  /// Authentication type to use for connection
  final pulumi.Input<String?>? authentication,

  /// EZConnect or TNSName connection string.
  required final pulumi.Input<String> dataSource,

  /// Password credential.
  final pulumi.Input<String?>? password,

  /// port for server
  final pulumi.Input<int?>? port,

  /// name of the server
  final pulumi.Input<String?>? serverName,

  /// server version
  final pulumi.Input<String?>? serverVersion,

  /// Type of connection info
  /// Expected value is 'OracleConnectionInfo'.
  required final pulumi.Input<String> type,

  /// User name
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': ?authentication,
      'dataSource': dataSource,
      'password': ?password,
      'port': ?port,
      'serverName': ?serverName,
      'serverVersion': ?serverVersion,
      'type': type,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalInput(
        map['authentication'],
        pulumi.decodeString,
      ),
      dataSource: pulumi.decodeInput(map['dataSource'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
