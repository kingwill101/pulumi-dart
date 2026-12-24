// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_map_env_source.dart';
import 'secret_env_source.dart';

/// Not supported by Cloud Run. EnvFromSource represents the source of a set of ConfigMaps
class const EnvFromSource({
  /// The ConfigMap to select from
  final pulumi.Input<ConfigMapEnvSource?>? configMapRef,

  /// An optional identifier to prepend to each key in the ConfigMap. Must be a C_IDENTIFIER.
  final pulumi.Input<String?>? prefix,

  /// The Secret to select from
  final pulumi.Input<SecretEnvSource?>? secretRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configMapRef':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigMapEnvSource,
            Map<String, dynamic>
          >(configMapRef, (value) => value.toMap()),
      'prefix': ?prefix,
      'secretRef':
          ?pulumi.Input.mapOptionalInputValue<
            SecretEnvSource,
            Map<String, dynamic>
          >(secretRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configMapRef: pulumi.decodeOptionalObjectInput(
        map['configMapRef'],
        ConfigMapEnvSource.fromMap,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      secretRef: pulumi.decodeOptionalObjectInput(
        map['secretRef'],
        SecretEnvSource.fromMap,
      ),
    );
  }
}
