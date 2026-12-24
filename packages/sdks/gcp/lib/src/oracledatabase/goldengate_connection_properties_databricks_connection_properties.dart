// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesDatabricksConnectionProperties({
  /// Authentication type for Databricks.
  /// Possible values:
  /// PERSONAL_ACCESS_TOKEN
  /// OAUTH_M2M
  final pulumi.Input<String?>? authenticationType,

  /// OAuth client id, only applicable for authenticationType == OAUTH_M2M
  final pulumi.Input<String?>? clientId,

  /// OAuth client secret, only applicable for authenticationType == OAUTH_M2M
  final pulumi.Input<String?>? clientSecret,

  /// Connection URL.
  /// e.g.:
  /// 'jdbc:databricks://adb-33934.4.azuredatabricks.net:443/default;transportMode=http;ssl=1;httpPath=sql/protocolv1/o/3393########44/0##3-7-hlrb'
  final pulumi.Input<String?>? connectionUrl,

  /// Input only. The password Oracle Goldengate uses for Db2 connection in plain text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password Oracle Goldengate uses for Db2 connection.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// External storage credential name to access files on object
  /// storage such as ADLS Gen2, S3 or Cloud Storage.
  final pulumi.Input<String?>? storageCredential,

  /// The technology type of Db2Connection.
  final pulumi.Input<String?>? technologyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'connectionUrl': ?connectionUrl,
      'password': ?password,
      'passwordSecretVersion': ?passwordSecretVersion,
      'storageCredential': ?storageCredential,
      'technologyType': ?technologyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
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
      storageCredential: pulumi.decodeOptionalInput(
        map['storageCredential'],
        pulumi.decodeString,
      ),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
    );
  }
}
