// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesSnowflakeConnectionProperties({
  /// Used authentication mechanism to access Snowflake.
  /// Possible values:
  /// BASIC
  /// KEY_PAIR
  final pulumi.Input<String?>? authenticationType,

  /// JDBC connection URL.
  /// e.g.:
  /// 'jdbc:snowflake://.snowflakecomputing.com/?warehouse=&db='
  final pulumi.Input<String?>? connectionUrl,

  /// Input only. The password Oracle Goldengate uses to connect to Snowflake platform
  /// in plain text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password Oracle Goldengate uses to connect to Snowflake platform.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// The content of private key file in PEM format.
  final pulumi.Input<String?>? privateKeyFile,

  /// Password if the private key file is encrypted.
  final pulumi.Input<String?>? privateKeyPassphraseSecret,

  /// The technology type of SnowflakeConnection.
  final pulumi.Input<String?>? technologyType,

  /// The username Oracle Goldengate uses to connect to Snowflake.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'connectionUrl': ?connectionUrl,
      'password': ?password,
      'passwordSecretVersion': ?passwordSecretVersion,
      'privateKeyFile': ?privateKeyFile,
      'privateKeyPassphraseSecret': ?privateKeyPassphraseSecret,
      'technologyType': ?technologyType,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      connectionUrl: pulumi.decodeOptionalInput(
        map['connectionUrl'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordSecretVersion: pulumi.decodeOptionalInput(
        map['passwordSecretVersion'],
        pulumi.decodeString,
      ),
      privateKeyFile: pulumi.decodeOptionalInput(
        map['privateKeyFile'],
        pulumi.decodeString,
      ),
      privateKeyPassphraseSecret: pulumi.decodeOptionalInput(
        map['privateKeyPassphraseSecret'],
        pulumi.decodeString,
      ),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
