// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_key_response.dart';
import 'secret_response.dart';

/// ConfigVariable represents a configuration variable present in a Connection. or AuthConfig.
class const ConfigVariableResponse({
  /// Value is a bool.
  required final pulumi.Input<bool> boolValue,

  /// Value is a Encryption Key.
  required final pulumi.Input<EncryptionKeyResponse> encryptionKeyValue,

  /// Value is an integer
  required final pulumi.Input<String> intValue,

  /// Key of the config variable.
  required final pulumi.Input<String> key,

  /// Value is a secret.
  required final pulumi.Input<SecretResponse> secretValue,

  /// Value is a string.
  required final pulumi.Input<String> stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolValue': boolValue,
      'encryptionKeyValue':
          pulumi.Input.mapInputValue<
            EncryptionKeyResponse,
            Map<String, dynamic>
          >(encryptionKeyValue, (value) => value.toMap()),
      'intValue': intValue,
      'key': key,
      'secretValue':
          pulumi.Input.mapInputValue<SecretResponse, Map<String, dynamic>>(
            secretValue,
            (value) => value.toMap(),
          ),
      'stringValue': stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolValue: pulumi.decodeInput(map['boolValue'], pulumi.decodeBool),
      encryptionKeyValue: pulumi.decodeObjectInput(
        map['encryptionKeyValue'],
        EncryptionKeyResponse.fromMap,
      ),
      intValue: pulumi.decodeInput(map['intValue'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      secretValue: pulumi.decodeObjectInput(
        map['secretValue'],
        SecretResponse.fromMap,
      ),
      stringValue: pulumi.decodeInput(map['stringValue'], pulumi.decodeString),
    );
  }
}
