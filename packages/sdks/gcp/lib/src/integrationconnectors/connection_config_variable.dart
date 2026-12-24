// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_config_variable_encryption_key_value.dart';
import 'connection_config_variable_secret_value.dart';

class const ConnectionConfigVariable({
  /// Boolean Value of configVariable
  final pulumi.Input<bool?>? booleanValue,

  /// Encryption key value of configVariable.
  /// Structure is documented below.
  final pulumi.Input<ConnectionConfigVariableEncryptionKeyValue?>?
  encryptionKeyValue,

  /// Integer Value of configVariable
  final pulumi.Input<int?>? integerValue,

  /// Key for the configVariable
  required final pulumi.Input<String> key,

  /// Secret value of configVariable.
  /// Structure is documented below.
  final pulumi.Input<ConnectionConfigVariableSecretValue?>? secretValue,

  /// String Value of configVariabley
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanValue': ?booleanValue,
      'encryptionKeyValue':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionConfigVariableEncryptionKeyValue,
            Map<String, dynamic>
          >(encryptionKeyValue, (value) => value.toMap()),
      'integerValue': ?integerValue,
      'key': key,
      'secretValue':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionConfigVariableSecretValue,
            Map<String, dynamic>
          >(secretValue, (value) => value.toMap()),
      'stringValue': ?stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanValue: pulumi.decodeOptionalInput(
        map['booleanValue'],
        pulumi.decodeBool,
      ),
      encryptionKeyValue: pulumi.decodeOptionalObjectInput(
        map['encryptionKeyValue'],
        ConnectionConfigVariableEncryptionKeyValue.fromMap,
      ),
      integerValue: pulumi.decodeOptionalInput(
        map['integerValue'],
        pulumi.decodeInt,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      secretValue: pulumi.decodeOptionalObjectInput(
        map['secretValue'],
        ConnectionConfigVariableSecretValue.fromMap,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
