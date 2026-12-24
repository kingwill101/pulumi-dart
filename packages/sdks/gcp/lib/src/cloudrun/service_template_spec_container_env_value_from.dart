// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_template_spec_container_env_value_from_secret_key_ref.dart';

class const ServiceTemplateSpecContainerEnvValueFrom({
  /// Selects a key (version) of a secret in Secret Manager.
  /// Structure is documented below.
  required final pulumi.Input<
    ServiceTemplateSpecContainerEnvValueFromSecretKeyRef
  >
  secretKeyRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretKeyRef':
          pulumi.Input.mapInputValue<
            ServiceTemplateSpecContainerEnvValueFromSecretKeyRef,
            Map<String, dynamic>
          >(secretKeyRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretKeyRef: pulumi.decodeObjectInput(
        map['secretKeyRef'],
        ServiceTemplateSpecContainerEnvValueFromSecretKeyRef.fromMap,
      ),
    );
  }
}
