// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudServiceContainerRegistry({
  /// Specifies the name of the container registry.
  required final pulumi.Input<String> name,

  /// Specifies the password of the container registry.
  required final pulumi.Input<String> password,

  /// Specifies the login server of the container registry.
  required final pulumi.Input<String> server,

  /// Specifies the username of the container registry.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'password': password,
      'server': server,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
