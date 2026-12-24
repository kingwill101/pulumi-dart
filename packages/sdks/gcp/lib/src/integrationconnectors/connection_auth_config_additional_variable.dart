// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_auth_config_additional_variable_encryption_key_value.dart';
import 'connection_auth_config_additional_variable_secret_value.dart';

class const ConnectionAuthConfigAdditionalVariable({
  /// Boolean Value of configVariable.
  final pulumi.Input<bool?>? booleanValue,

  /// Encryption key value of configVariable.
  /// Structure is documented below.
  final pulumi.Input<ConnectionAuthConfigAdditionalVariableEncryptionKeyValue?>?
  encryptionKeyValue,

  /// Integer Value of configVariable.
  final pulumi.Input<int?>? integerValue,

  /// Key for the configVariable
  required final pulumi.Input<String> key,

  /// Secret value of configVariable
  /// Structure is documented below.
  final pulumi.Input<ConnectionAuthConfigAdditionalVariableSecretValue?>?
  secretValue,

  /// String Value of configVariabley.
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanValue': ?booleanValue,
      'encryptionKeyValue':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfigAdditionalVariableEncryptionKeyValue,
            Map<String, dynamic>
          >(encryptionKeyValue, (value) => value.toMap()),
      'integerValue': ?integerValue,
      'key': key,
      'secretValue':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfigAdditionalVariableSecretValue,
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
        ConnectionAuthConfigAdditionalVariableEncryptionKeyValue.fromMap,
      ),
      integerValue: pulumi.decodeOptionalInput(
        map['integerValue'],
        pulumi.decodeInt,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      secretValue: pulumi.decodeOptionalObjectInput(
        map['secretValue'],
        ConnectionAuthConfigAdditionalVariableSecretValue.fromMap,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
