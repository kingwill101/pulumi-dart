// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionProfileOracleProfile({
  /// Connection string attributes
  final pulumi.Input<Map<String, String>?>? connectionAttributes,

  /// Database for the Oracle connection.
  required final pulumi.Input<String> databaseService,

  /// Hostname for the Oracle connection.
  required final pulumi.Input<String> hostname,

  /// Password for the Oracle connection.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? password,

  /// Port for the Oracle connection.
  final pulumi.Input<int?>? port,

  /// A reference to a Secret Manager resource name storing the user's password.
  final pulumi.Input<String?>? secretManagerStoredPassword,

  /// Username for the Oracle connection.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionAttributes': ?connectionAttributes,
      'databaseService': databaseService,
      'hostname': hostname,
      'password': ?password,
      'port': ?port,
      'secretManagerStoredPassword': ?secretManagerStoredPassword,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionAttributes: pulumi.decodeOptionalInput(
        map['connectionAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      databaseService: pulumi.decodeInput(
        map['databaseService'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      secretManagerStoredPassword: pulumi.decodeOptionalInput(
        map['secretManagerStoredPassword'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
