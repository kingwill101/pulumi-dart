// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_key.dart';
import 'secret.dart';

/// ConfigVariable represents a configuration variable present in a Connection. or AuthConfig.
class const ConfigVariable({
  /// Value is a bool.
  final pulumi.Input<bool?>? boolValue,

  /// Value is a Encryption Key.
  final pulumi.Input<EncryptionKey?>? encryptionKeyValue,

  /// Value is an integer
  final pulumi.Input<String?>? intValue,

  /// Key of the config variable.
  final pulumi.Input<String?>? key,

  /// Value is a secret.
  final pulumi.Input<Secret?>? secretValue,

  /// Value is a string.
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolValue': ?boolValue,
      'encryptionKeyValue':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionKey,
            Map<String, dynamic>
          >(encryptionKeyValue, (value) => value.toMap()),
      'intValue': ?intValue,
      'key': ?key,
      'secretValue':
          ?pulumi.Input.mapOptionalInputValue<Secret, Map<String, dynamic>>(
            secretValue,
            (value) => value.toMap(),
          ),
      'stringValue': ?stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolValue: pulumi.decodeOptionalInput(
        map['boolValue'],
        pulumi.decodeBool,
      ),
      encryptionKeyValue: pulumi.decodeOptionalObjectInput(
        map['encryptionKeyValue'],
        EncryptionKey.fromMap,
      ),
      intValue: pulumi.decodeOptionalInput(
        map['intValue'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      secretValue: pulumi.decodeOptionalObjectInput(
        map['secretValue'],
        Secret.fromMap,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
