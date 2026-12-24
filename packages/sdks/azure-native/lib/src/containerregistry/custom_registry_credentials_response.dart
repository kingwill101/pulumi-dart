// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_object_response.dart';

/// Describes the credentials that will be used to access a custom registry during a run.
class const CustomRegistryCredentialsResponse({
  /// Indicates the managed identity assigned to the custom credential. If a user-assigned identity
  /// this value is the Client ID. If a system-assigned identity, the value will be `system`. In
  /// the case of a system-assigned identity, the Client ID will be determined by the runner. This
  /// identity may be used to authenticate to key vault to retrieve credentials or it may be the only
  /// source of authentication used for accessing the registry.
  final pulumi.Input<String?>? identity,

  /// The password for logging into the custom registry. The password is a secret
  /// object that allows multiple ways of providing the value for it.
  final pulumi.Input<SecretObjectResponse?>? password,

  /// The username for logging into the custom registry.
  final pulumi.Input<SecretObjectResponse?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': ?identity,
      'password':
          ?pulumi.Input.mapOptionalInputValue<
            SecretObjectResponse,
            Map<String, dynamic>
          >(password, (value) => value.toMap()),
      'userName':
          ?pulumi.Input.mapOptionalInputValue<
            SecretObjectResponse,
            Map<String, dynamic>
          >(userName, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalObjectInput(
        map['password'],
        SecretObjectResponse.fromMap,
      ),
      userName: pulumi.decodeOptionalObjectInput(
        map['userName'],
        SecretObjectResponse.fromMap,
      ),
    );
  }
}
