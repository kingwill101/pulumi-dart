// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information for connecting to PostgreSQL server
class PostgreSqlConnectionInfoResponse {
  /// Additional connection settings
  final pulumi.Input<String?>? additionalSettings;

  /// Authentication type to use for connection
  final pulumi.Input<String?>? authentication;

  /// Data source
  final pulumi.Input<String?>? dataSource;

  /// Name of the database
  final pulumi.Input<String?>? databaseName;

  /// Whether to encrypt the connection
  final pulumi.Input<bool?>? encryptConnection;

  /// Password credential.
  final pulumi.Input<String?>? password;

  /// Port for Server
  final pulumi.Input<int> port;

  /// server brand version
  final pulumi.Input<String?>? serverBrandVersion;

  /// Name of the server
  final pulumi.Input<String> serverName;

  /// server version
  final pulumi.Input<String?>? serverVersion;

  /// Whether to trust the server certificate
  final pulumi.Input<bool?>? trustServerCertificate;

  /// Type of connection info
  /// Expected value is 'PostgreSqlConnectionInfo'.
  final pulumi.Input<String> type;

  /// User name
  final pulumi.Input<String?>? userName;

  /// Creates a new [PostgreSqlConnectionInfoResponse].
  /// [additionalSettings] Additional connection settings
  /// [authentication] Authentication type to use for connection
  /// [dataSource] Data source
  /// [databaseName] Name of the database
  /// [encryptConnection] Whether to encrypt the connection
  /// [password] Password credential.
  /// [port] Port for Server
  /// [serverBrandVersion] server brand version
  /// [serverName] Name of the server
  /// [serverVersion] server version
  /// [trustServerCertificate] Whether to trust the server certificate
  /// [type] Type of connection info
  /// [userName] User name
  new({
    this.additionalSettings,
    this.authentication,
    this.dataSource,
    this.databaseName,
    pulumi.Input<bool?>? encryptConnection,
    this.password,
    required this.port,
    this.serverBrandVersion,
    required this.serverName,
    this.serverVersion,
    pulumi.Input<bool?>? trustServerCertificate,
    required this.type,
    this.userName,
  }) : encryptConnection = encryptConnection ?? pulumi.Input.fromValue(true),
       trustServerCertificate =
           trustServerCertificate ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalSettings': ?additionalSettings,
      'authentication': ?authentication,
      'dataSource': ?dataSource,
      'databaseName': ?databaseName,
      'encryptConnection': ?encryptConnection,
      'password': ?password,
      'port': port,
      'serverBrandVersion': ?serverBrandVersion,
      'serverName': serverName,
      'serverVersion': ?serverVersion,
      'trustServerCertificate': ?trustServerCertificate,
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
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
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
      serverBrandVersion: pulumi.decodeOptionalInput(
        map['serverBrandVersion'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
      trustServerCertificate: pulumi.decodeOptionalInput(
        map['trustServerCertificate'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
