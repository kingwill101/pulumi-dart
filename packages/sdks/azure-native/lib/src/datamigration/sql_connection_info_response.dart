// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information for connecting to SQL database server
class SqlConnectionInfoResponse {
  /// Additional connection settings
  final pulumi.Input<String?>? additionalSettings;

  /// Authentication type to use for connection
  final pulumi.Input<String?>? authentication;

  /// Data source in the format Protocol:MachineName\SQLServerInstanceName,PortNumber
  final pulumi.Input<String> dataSource;

  /// Whether to encrypt the connection
  final pulumi.Input<bool?>? encryptConnection;

  /// Password credential.
  final pulumi.Input<String?>? password;

  /// Server platform type for connection
  final pulumi.Input<String?>? platform;

  /// Port for Server
  final pulumi.Input<int?>? port;

  /// Represents the ID of an HTTP resource represented by an Azure resource provider.
  final pulumi.Input<String?>? resourceId;

  /// server brand version
  final pulumi.Input<String?>? serverBrandVersion;

  /// name of the server
  final pulumi.Input<String?>? serverName;

  /// server version
  final pulumi.Input<String?>? serverVersion;

  /// Whether to trust the server certificate
  final pulumi.Input<bool?>? trustServerCertificate;

  /// Type of connection info
  /// Expected value is 'SqlConnectionInfo'.
  final pulumi.Input<String> type;

  /// User name
  final pulumi.Input<String?>? userName;

  /// Creates a new [SqlConnectionInfoResponse].
  /// [additionalSettings] Additional connection settings
  /// [authentication] Authentication type to use for connection
  /// [dataSource] Data source in the format Protocol:MachineName\SQLServerInstanceName,PortNumber
  /// [encryptConnection] Whether to encrypt the connection
  /// [password] Password credential.
  /// [platform] Server platform type for connection
  /// [port] Port for Server
  /// [resourceId] Represents the ID of an HTTP resource represented by an Azure resource provider.
  /// [serverBrandVersion] server brand version
  /// [serverName] name of the server
  /// [serverVersion] server version
  /// [trustServerCertificate] Whether to trust the server certificate
  /// [type] Type of connection info
  /// [userName] User name
  new({
    this.additionalSettings,
    this.authentication,
    required this.dataSource,
    pulumi.Input<bool?>? encryptConnection,
    this.password,
    this.platform,
    this.port,
    this.resourceId,
    this.serverBrandVersion,
    this.serverName,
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
      'dataSource': dataSource,
      'encryptConnection': ?encryptConnection,
      'password': ?password,
      'platform': ?platform,
      'port': ?port,
      'resourceId': ?resourceId,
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
      dataSource: pulumi.decodeInput(map['dataSource'], pulumi.decodeString),
      encryptConnection: pulumi.decodeOptionalInput(
        map['encryptConnection'],
        pulumi.decodeBool,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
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
