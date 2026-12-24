// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information for connecting to MySQL server
class MySqlConnectionInfoResponse {
  /// Additional connection settings
  final pulumi.Input<String?>? additionalSettings;

  /// Authentication type to use for connection
  final pulumi.Input<String?>? authentication;

  /// Data source
  final pulumi.Input<String?>? dataSource;

  /// Whether to encrypt the connection
  final pulumi.Input<bool?>? encryptConnection;

  /// Password credential.
  final pulumi.Input<String?>? password;

  /// Port for Server
  final pulumi.Input<int> port;

  /// Name of the server
  final pulumi.Input<String> serverName;

  /// Type of connection info
  /// Expected value is 'MySqlConnectionInfo'.
  final pulumi.Input<String> type;

  /// User name
  final pulumi.Input<String?>? userName;

  /// Creates a new [MySqlConnectionInfoResponse].
  /// [additionalSettings] Additional connection settings
  /// [authentication] Authentication type to use for connection
  /// [dataSource] Data source
  /// [encryptConnection] Whether to encrypt the connection
  /// [password] Password credential.
  /// [port] Port for Server
  /// [serverName] Name of the server
  /// [type] Type of connection info
  /// [userName] User name
  new({
    this.additionalSettings,
    this.authentication,
    this.dataSource,
    pulumi.Input<bool?>? encryptConnection,
    this.password,
    required this.port,
    required this.serverName,
    required this.type,
    this.userName,
  }) : encryptConnection = encryptConnection ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalSettings': ?additionalSettings,
      'authentication': ?authentication,
      'dataSource': ?dataSource,
      'encryptConnection': ?encryptConnection,
      'password': ?password,
      'port': port,
      'serverName': serverName,
      'type': type,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalSettings: pulumi.decodeOptionalInput(
        map['additionalSettings'],
        pulumi.decodeString,
      ),
      authentication: pulumi.decodeOptionalInput(
        map['authentication'],
        pulumi.decodeString,
      ),
      dataSource: pulumi.decodeOptionalInput(
        map['dataSource'],
        pulumi.decodeString,
      ),
      encryptConnection: pulumi.decodeOptionalInput(
        map['encryptConnection'],
        pulumi.decodeBool,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
