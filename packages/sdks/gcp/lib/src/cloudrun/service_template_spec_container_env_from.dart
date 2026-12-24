// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_template_spec_container_env_from_config_map_ref.dart';
import 'service_template_spec_container_env_from_secret_ref.dart';

class const ServiceTemplateSpecContainerEnvFrom({
  /// The ConfigMap to select from.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateSpecContainerEnvFromConfigMapRef?>?
  configMapRef,

  /// An optional identifier to prepend to each key in the ConfigMap.
  final pulumi.Input<String?>? prefix,

  /// The Secret to select from.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateSpecContainerEnvFromSecretRef?>? secretRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configMapRef':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateSpecContainerEnvFromConfigMapRef,
            Map<String, dynamic>
          >(configMapRef, (value) => value.toMap()),
      'prefix': ?prefix,
      'secretRef':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateSpecContainerEnvFromSecretRef,
            Map<String, dynamic>
          >(secretRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configMapRef: pulumi.decodeOptionalObjectInput(
        map['configMapRef'],
        ServiceTemplateSpecContainerEnvFromConfigMapRef.fromMap,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      secretRef: pulumi.decodeOptionalObjectInput(
        map['secretRef'],
        ServiceTemplateSpecContainerEnvFromSecretRef.fromMap,
      ),
    );
  }
}
