// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataProviderSettingsMongoDbSettings({
  /// Authentication mechanism for the connection. Valid values: `default`, `mongodbCr`, and `scramSha1`.
  final pulumi.Input<String?>? authMechanism,

  /// Database used to verify credentials. Defaults to `admin`. Not used when `authType` is `no`.
  final pulumi.Input<String?>? authSource,

  /// Authentication type for the connection. Valid values: `no` and `password`.
  final pulumi.Input<String?>? authType,

  /// ARN of the DMS certificate used for the SSL connection.
  final pulumi.Input<String?>? certificateArn,

  /// Database name on the MongoDB data provider.
  final pulumi.Input<String?>? databaseName,

  /// Port of the MongoDB server. Valid values are between `1` and `65535`.
  final pulumi.Input<int?>? port,

  /// Hostname of the MongoDB server.
  final pulumi.Input<String?>? serverName,

  /// SSL mode for the connection. Valid values: `none`, `require`, `verify-ca`, and `verify-full`. Defaults to `none`.
  final pulumi.Input<String?>? sslMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMechanism': ?authMechanism,
      'authSource': ?authSource,
      'authType': ?authType,
      'certificateArn': ?certificateArn,
      'databaseName': ?databaseName,
      'port': ?port,
      'serverName': ?serverName,
      'sslMode': ?sslMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMechanism: pulumi.decodeOptionalInput(
        map['authMechanism'],
        pulumi.decodeString,
      ),
      authSource: pulumi.decodeOptionalInput(
        map['authSource'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeOptionalInput(
        map['authType'],
        pulumi.decodeString,
      ),
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], pulumi.decodeString),
    );
  }
}
