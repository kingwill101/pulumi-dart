// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_template_container_env_value_source_secret_key_ref.dart';

class const ServiceTemplateContainerEnvValueSource({
  /// Selects a secret and a specific version from Cloud Secret Manager.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateContainerEnvValueSourceSecretKeyRef?>?
  secretKeyRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretKeyRef':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateContainerEnvValueSourceSecretKeyRef,
            Map<String, dynamic>
          >(secretKeyRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretKeyRef: pulumi.decodeOptionalObjectInput(
        map['secretKeyRef'],
        ServiceTemplateContainerEnvValueSourceSecretKeyRef.fromMap,
      ),
    );
  }
}
