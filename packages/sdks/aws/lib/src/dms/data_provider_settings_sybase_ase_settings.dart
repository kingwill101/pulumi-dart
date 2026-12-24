// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataProviderSettingsSybaseAseSettings({
  /// ARN of the DMS certificate used for the SSL connection.
  final pulumi.Input<String?>? certificateArn,

  /// Database name on the SAP ASE data provider.
  final pulumi.Input<String?>? databaseName,

  /// Whether to encrypt the connection password during transmission. Defaults to `true`.
  final pulumi.Input<bool?>? encryptPassword,

  /// Port of the SAP ASE server. Valid values are between `1` and `65535`.
  final pulumi.Input<int?>? port,

  /// Hostname of the SAP ASE server.
  final pulumi.Input<String?>? serverName,

  /// SSL mode for the connection. Valid values: `none`, `require`, `verify-ca`, and `verify-full`. Defaults to `none`.
  final pulumi.Input<String?>? sslMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateArn': ?certificateArn,
      'databaseName': ?databaseName,
      'encryptPassword': ?encryptPassword,
      'port': ?port,
      'serverName': ?serverName,
      'sslMode': ?sslMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      encryptPassword: pulumi.decodeOptionalInput(
        map['encryptPassword'],
        pulumi.decodeBool,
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
