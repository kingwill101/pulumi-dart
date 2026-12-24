// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryImageBuildAuthConfig({
  /// the auth token
  final pulumi.Input<String?>? auth,

  /// the user emal
  final pulumi.Input<String?>? email,

  /// hostname of the registry
  required final pulumi.Input<String> hostName,

  /// the identity token
  final pulumi.Input<String?>? identityToken,

  /// the registry password
  final pulumi.Input<String?>? password,

  /// the registry token
  final pulumi.Input<String?>? registryToken,

  /// the server address
  final pulumi.Input<String?>? serverAddress,

  /// the registry user name
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auth': ?auth,
      'email': ?email,
      'hostName': hostName,
      'identityToken': ?identityToken,
      'password': ?password,
      'registryToken': ?registryToken,
      'serverAddress': ?serverAddress,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeOptionalInput(map['auth'], pulumi.decodeString),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      identityToken: pulumi.decodeOptionalInput(
        map['identityToken'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      registryToken: pulumi.decodeOptionalInput(
        map['registryToken'],
        pulumi.decodeString,
      ),
      serverAddress: pulumi.decodeOptionalInput(
        map['serverAddress'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
