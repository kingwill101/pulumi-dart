// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a connection to a MongoDB data source
class MongoDbConnectionInfoResponse {
  /// Additional connection settings
  final pulumi.Input<String?>? additionalSettings;

  /// Authentication type to use for connection
  final pulumi.Input<String?>? authentication;

  /// A MongoDB connection string or blob container URL. The user name and password can be specified here or in the userName and password properties
  final pulumi.Input<String> connectionString;

  /// Data source
  final pulumi.Input<String?>? dataSource;

  /// Whether to encrypt the connection
  final pulumi.Input<bool?>? encryptConnection;
  final pulumi.Input<bool?>? enforceSSL;

  /// Password credential.
  final pulumi.Input<String?>? password;

  /// port for server
  final pulumi.Input<int?>? port;

  /// server brand version
  final pulumi.Input<String?>? serverBrandVersion;

  /// name of the server
  final pulumi.Input<String?>? serverName;

  /// server version
  final pulumi.Input<String?>? serverVersion;

  /// Whether to trust the server certificate
  final pulumi.Input<bool?>? trustServerCertificate;

  /// Type of connection info
  /// Expected value is 'MongoDbConnectionInfo'.
  final pulumi.Input<String> type;

  /// User name
  final pulumi.Input<String?>? userName;

  /// Creates a new [MongoDbConnectionInfoResponse].
  /// [additionalSettings] Additional connection settings
  /// [authentication] Authentication type to use for connection
  /// [connectionString] A MongoDB connection string or blob container URL. The user name and password can be specified here or in the userName and password properties
  /// [dataSource] Data source
  /// [encryptConnection] Whether to encrypt the connection
  /// [enforceSSL] Optional.
  /// [password] Password credential.
  /// [port] port for server
  /// [serverBrandVersion] server brand version
  /// [serverName] name of the server
  /// [serverVersion] server version
  /// [trustServerCertificate] Whether to trust the server certificate
  /// [type] Type of connection info
  /// [userName] User name
  new({
    this.additionalSettings,
    this.authentication,
    required this.connectionString,
    this.dataSource,
    this.encryptConnection,
    this.enforceSSL,
    this.password,
    this.port,
    this.serverBrandVersion,
    this.serverName,
    this.serverVersion,
    pulumi.Input<bool?>? trustServerCertificate,
    required this.type,
    this.userName,
  }) : trustServerCertificate =
           trustServerCertificate ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalSettings': ?additionalSettings,
      'authentication': ?authentication,
      'connectionString': connectionString,
      'dataSource': ?dataSource,
      'encryptConnection': ?encryptConnection,
      'enforceSSL': ?enforceSSL,
      'password': ?password,
      'port': ?port,
      'serverBrandVersion': ?serverBrandVersion,
      'serverName': ?serverName,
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
      connectionString: pulumi.decodeInput(
        map['connectionString'],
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
      enforceSSL: pulumi.decodeOptionalInput(
        map['enforceSSL'],
        pulumi.decodeBool,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      serverBrandVersion: pulumi.decodeOptionalInput(
        map['serverBrandVersion'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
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
