// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImageRepositoryCredentialsResponse({
  /// The password or token used to access an image in the target repository.
  required final pulumi.Input<String> password,

  /// The URL of the authentication server used to validate the repository credentials.
  required final pulumi.Input<String> registryUrl,

  /// The username used to access an image in the target repository.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': password,
      'registryUrl': registryUrl,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      registryUrl: pulumi.decodeInput(map['registryUrl'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
