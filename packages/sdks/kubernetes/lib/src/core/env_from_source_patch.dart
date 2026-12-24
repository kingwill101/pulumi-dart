// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_map_env_source_patch.dart';
import 'secret_env_source_patch.dart';

/// EnvFromSource represents the source of a set of ConfigMaps or Secrets
class const EnvFromSourcePatch({
  /// The ConfigMap to select from
  final pulumi.Input<ConfigMapEnvSourcePatch?>? configMapRef,

  /// Optional text to prepend to the name of each environment variable. May consist of any printable ASCII characters except '='.
  final pulumi.Input<String?>? prefix,

  /// The Secret to select from
  final pulumi.Input<SecretEnvSourcePatch?>? secretRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configMapRef':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigMapEnvSourcePatch,
            Map<String, dynamic>
          >(configMapRef, (value) => value.toMap()),
      'prefix': ?prefix,
      'secretRef':
          ?pulumi.Input.mapOptionalInputValue<
            SecretEnvSourcePatch,
            Map<String, dynamic>
          >(secretRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configMapRef: pulumi.decodeOptionalObjectInput(
        map['configMapRef'],
        ConfigMapEnvSourcePatch.fromMap,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      secretRef: pulumi.decodeOptionalObjectInput(
        map['secretRef'],
        SecretEnvSourcePatch.fromMap,
      ),
    );
  }
}
