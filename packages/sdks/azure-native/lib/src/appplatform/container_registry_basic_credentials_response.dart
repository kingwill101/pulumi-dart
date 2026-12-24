// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The basic authentication properties for the container registry resource.
class const ContainerRegistryBasicCredentialsResponse({
  /// The login server of the Container Registry.
  required final pulumi.Input<String> server,

  /// The credential type of the container registry credentials.
  /// Expected value is 'BasicAuth'.
  required final pulumi.Input<String> type,

  /// The username of the Container Registry.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'server': server,
      'type': type,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
