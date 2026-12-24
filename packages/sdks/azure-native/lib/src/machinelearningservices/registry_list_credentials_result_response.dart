// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'password_response.dart';

class const RegistryListCredentialsResultResponse({
  /// The location of the workspace ACR
  required final pulumi.Input<String> location,
  final pulumi.Input<List<PasswordResponse>?>? passwords,

  /// The username of the workspace ACR
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'passwords':
          ?pulumi.Input.mapOptionalInputValue<
            List<PasswordResponse>,
            List<Map<String, dynamic>>
          >(
            passwords,
            (value) =>
                pulumi.Input.encodeList<PasswordResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      passwords: pulumi.decodeOptionalInput(
        map['passwords'],
        (value) => pulumi.decodeObjectList(value, PasswordResponse.fromMap),
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
