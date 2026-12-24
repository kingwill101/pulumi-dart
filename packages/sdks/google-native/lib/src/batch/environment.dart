// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kmsenv_map.dart';

/// An Environment describes a collection of environment variables to set when executing Tasks.
class const Environment({
  /// An encrypted JSON dictionary where the key/value pairs correspond to environment variable names and their values.
  final pulumi.Input<KMSEnvMap?>? encryptedVariables,

  /// A map of environment variable names to Secret Manager secret names. The VM will access the named secrets to set the value of each environment variable.
  final pulumi.Input<Map<String, String>?>? secretVariables,

  /// A map of environment variable names to values.
  final pulumi.Input<Map<String, String>?>? variables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptedVariables':
          ?pulumi.Input.mapOptionalInputValue<KMSEnvMap, Map<String, dynamic>>(
            encryptedVariables,
            (value) => value.toMap(),
          ),
      'secretVariables': ?secretVariables,
      'variables': ?variables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptedVariables: pulumi.decodeOptionalObjectInput(
        map['encryptedVariables'],
        KMSEnvMap.fromMap,
      ),
      secretVariables: pulumi.decodeOptionalInput(
        map['secretVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      variables: pulumi.decodeOptionalInput(
        map['variables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
