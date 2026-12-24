// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_eventing_config_auth_config_additional_variable_encryption_key_value.dart';
import 'connection_eventing_config_auth_config_additional_variable_secret_value.dart';

class const ConnectionEventingConfigAuthConfigAdditionalVariable({
  /// Boolean Value of configVariable.
  final pulumi.Input<bool?>? booleanValue,

  /// Encryption key value of configVariable.
  /// Structure is documented below.
  final pulumi.Input<
    ConnectionEventingConfigAuthConfigAdditionalVariableEncryptionKeyValue?
  >?
  encryptionKeyValue,

  /// Integer Value of configVariable.
  final pulumi.Input<int?>? integerValue,

  /// Key for the configVariable
  required final pulumi.Input<String> key,

  /// Secret value of configVariable
  /// Structure is documented below.
  final pulumi.Input<
    ConnectionEventingConfigAuthConfigAdditionalVariableSecretValue?
  >?
  secretValue,

  /// String Value of configVariabley.
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanValue': ?booleanValue,
      'encryptionKeyValue':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionEventingConfigAuthConfigAdditionalVariableEncryptionKeyValue,
            Map<String, dynamic>
          >(encryptionKeyValue, (value) => value.toMap()),
      'integerValue': ?integerValue,
      'key': key,
      'secretValue':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionEventingConfigAuthConfigAdditionalVariableSecretValue,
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
        ConnectionEventingConfigAuthConfigAdditionalVariableEncryptionKeyValue
            .fromMap,
      ),
      integerValue: pulumi.decodeOptionalInput(
        map['integerValue'],
        pulumi.decodeInt,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      secretValue: pulumi.decodeOptionalObjectInput(
        map['secretValue'],
        ConnectionEventingConfigAuthConfigAdditionalVariableSecretValue.fromMap,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
