// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesGoldengateConnectionProperties({
  /// The name of the GoldengateDeployment associated with the
  /// GoldengateConnection.
  /// Format:
  /// projects/{project}/locations/{location}/goldengateDeployments/{goldengate_deployment}
  final pulumi.Input<String?>? goldengateDeploymentId,

  /// The host of the GoldengateConnection.
  final pulumi.Input<String?>? host,

  /// Input only. The password used to connect to the Oracle Goldengate in plain text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password used to connect to the Oracle Goldengate.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// The port of the GoldengateConnection.
  final pulumi.Input<int?>? port,

  /// The technology type.
  final pulumi.Input<String?>? technologyType,

  /// The username credential.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goldengateDeploymentId': ?goldengateDeploymentId,
      'host': ?host,
      'password': ?password,
      'passwordSecretVersion': ?passwordSecretVersion,
      'port': ?port,
      'technologyType': ?technologyType,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goldengateDeploymentId: pulumi.decodeOptionalInput(
        map['goldengateDeploymentId'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordSecretVersion: pulumi.decodeOptionalInput(
        map['passwordSecretVersion'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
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
