// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesMongodbConnectionProperties({
  /// MongoDB connection string.
  /// e.g.: 'mongodb://mongodb0.example.com:27017/recordsrecords'
  final pulumi.Input<String?>? connectionString,

  /// The OCID of the Oracle Autonomous Json Database.
  final pulumi.Input<String?>? databaseId,

  /// Input only. The password Oracle Goldengate uses to connect the Mongodb connection in
  /// plain text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password Oracle Goldengate uses to connect the Mongodb connection.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// Security Type for MongoDB.
  /// Possible values:
  /// PLAIN
  /// TLS
  /// MTLS
  final pulumi.Input<String?>? securityProtocol,

  /// The technology type of MongodbConnection.
  final pulumi.Input<String?>? technologyType,

  /// Database Certificate - The content of a .pem file,
  /// containing the server public key (for 1 and 2-way SSL).
  final pulumi.Input<String?>? tlsCaFile,

  /// Client Certificate - The content of a .pem file, containing
  /// the client public key (for 2-way SSL).
  final pulumi.Input<String?>? tlsCertificateKeyFile,

  /// Input only. The Client Certificate key file password in plain text.
  final pulumi.Input<String?>? tlsCertificateKeyFilePassword,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the Client Certificate key file password in Secret Manager.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? tlsCertificateKeyFilePasswordSecretVersion,

  /// The username Oracle Goldengate uses to connect to the database.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': ?connectionString,
      'databaseId': ?databaseId,
      'password': ?password,
      'passwordSecretVersion': ?passwordSecretVersion,
      'securityProtocol': ?securityProtocol,
      'technologyType': ?technologyType,
      'tlsCaFile': ?tlsCaFile,
      'tlsCertificateKeyFile': ?tlsCertificateKeyFile,
      'tlsCertificateKeyFilePassword': ?tlsCertificateKeyFilePassword,
      'tlsCertificateKeyFilePasswordSecretVersion':
          ?tlsCertificateKeyFilePasswordSecretVersion,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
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
      securityProtocol: pulumi.decodeOptionalInput(
        map['securityProtocol'],
        pulumi.decodeString,
      ),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
      tlsCaFile: pulumi.decodeOptionalInput(
        map['tlsCaFile'],
        pulumi.decodeString,
      ),
      tlsCertificateKeyFile: pulumi.decodeOptionalInput(
        map['tlsCertificateKeyFile'],
        pulumi.decodeString,
      ),
      tlsCertificateKeyFilePassword: pulumi.decodeOptionalInput(
        map['tlsCertificateKeyFilePassword'],
        pulumi.decodeString,
      ),
      tlsCertificateKeyFilePasswordSecretVersion: pulumi.decodeOptionalInput(
        map['tlsCertificateKeyFilePasswordSecretVersion'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
