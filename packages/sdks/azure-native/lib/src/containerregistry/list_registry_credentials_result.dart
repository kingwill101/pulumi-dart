// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_password_response.dart';

/// Result data returned by listRegistryCredentials.
class const ListRegistryCredentialsResult({
  /// The list of passwords for a container registry.
  final List<RegistryPasswordResponse>? passwords,

  /// The username for a container registry.
  final String? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwords': ?switch (passwords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RegistryPasswordResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwords: pulumi.decodeOptional(
        map['passwords'],
        (value) =>
            pulumi.decodeObjectList(value, RegistryPasswordResponse.fromMap),
      ),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
    );
  }
}
