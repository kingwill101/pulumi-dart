// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_map_env_source_response.dart';
import 'secret_env_source_response.dart';

/// Not supported by Cloud Run. EnvFromSource represents the source of a set of ConfigMaps
class const EnvFromSourceResponse({
  /// The ConfigMap to select from
  required final pulumi.Input<ConfigMapEnvSourceResponse> configMapRef,

  /// An optional identifier to prepend to each key in the ConfigMap. Must be a C_IDENTIFIER.
  required final pulumi.Input<String> prefix,

  /// The Secret to select from
  required final pulumi.Input<SecretEnvSourceResponse> secretRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configMapRef':
          pulumi.Input.mapInputValue<
            ConfigMapEnvSourceResponse,
            Map<String, dynamic>
          >(configMapRef, (value) => value.toMap()),
      'prefix': prefix,
      'secretRef':
          pulumi.Input.mapInputValue<
            SecretEnvSourceResponse,
            Map<String, dynamic>
          >(secretRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configMapRef: pulumi.decodeObjectInput(
        map['configMapRef'],
        ConfigMapEnvSourceResponse.fromMap,
      ),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      secretRef: pulumi.decodeObjectInput(
        map['secretRef'],
        SecretEnvSourceResponse.fromMap,
      ),
    );
  }
}
