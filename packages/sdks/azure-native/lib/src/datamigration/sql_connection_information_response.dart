// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Source SQL Connection
class const SqlConnectionInformationResponse({
  /// Authentication type.
  final pulumi.Input<String?>? authentication,

  /// Data source.
  final pulumi.Input<String?>? dataSource,

  /// Whether to encrypt connection or not.
  final pulumi.Input<bool?>? encryptConnection,

  /// Password to connect to source SQL.
  final pulumi.Input<String?>? password,

  /// Whether to trust server certificate or not.
  final pulumi.Input<bool?>? trustServerCertificate,

  /// User name to connect to source SQL.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': ?authentication,
      'dataSource': ?dataSource,
      'encryptConnection': ?encryptConnection,
      'password': ?password,
      'trustServerCertificate': ?trustServerCertificate,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      trustServerCertificate: pulumi.decodeOptionalInput(
        map['trustServerCertificate'],
        pulumi.decodeBool,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
