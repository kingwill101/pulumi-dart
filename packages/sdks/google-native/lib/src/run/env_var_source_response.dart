// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_map_key_selector_response.dart';
import 'secret_key_selector_response.dart';

/// EnvVarSource represents a source for the value of an EnvVar.
class const EnvVarSourceResponse({
  /// Not supported by Cloud Run. Not supported in Cloud Run.
  required final pulumi.Input<ConfigMapKeySelectorResponse> configMapKeyRef,

  /// Selects a key (version) of a secret in Secret Manager.
  required final pulumi.Input<SecretKeySelectorResponse> secretKeyRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configMapKeyRef':
          pulumi.Input.mapInputValue<
            ConfigMapKeySelectorResponse,
            Map<String, dynamic>
          >(configMapKeyRef, (value) => value.toMap()),
      'secretKeyRef':
          pulumi.Input.mapInputValue<
            SecretKeySelectorResponse,
            Map<String, dynamic>
          >(secretKeyRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configMapKeyRef: pulumi.decodeObjectInput(
        map['configMapKeyRef'],
        ConfigMapKeySelectorResponse.fromMap,
      ),
      secretKeyRef: pulumi.decodeObjectInput(
        map['secretKeyRef'],
        SecretKeySelectorResponse.fromMap,
      ),
    );
  }
}
