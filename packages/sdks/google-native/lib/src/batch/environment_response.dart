// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kmsenv_map_response.dart';

/// An Environment describes a collection of environment variables to set when executing Tasks.
class const EnvironmentResponse({
  /// An encrypted JSON dictionary where the key/value pairs correspond to environment variable names and their values.
  required final pulumi.Input<KMSEnvMapResponse> encryptedVariables,

  /// A map of environment variable names to Secret Manager secret names. The VM will access the named secrets to set the value of each environment variable.
  required final pulumi.Input<Map<String, String>> secretVariables,

  /// A map of environment variable names to values.
  required final pulumi.Input<Map<String, String>> variables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptedVariables':
          pulumi.Input.mapInputValue<KMSEnvMapResponse, Map<String, dynamic>>(
            encryptedVariables,
            (value) => value.toMap(),
          ),
      'secretVariables': secretVariables,
      'variables': variables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptedVariables: pulumi.decodeObjectInput(
        map['encryptedVariables'],
        KMSEnvMapResponse.fromMap,
      ),
      secretVariables: pulumi.decodeInput(
        map['secretVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      variables: pulumi.decodeInput(
        map['variables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
