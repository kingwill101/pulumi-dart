// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_spec_container_env_value_from_secret_key_ref.dart';

class const GetServiceTemplateSpecContainerEnvValueFrom({
  /// Selects a key (version) of a secret in Secret Manager.
  required final pulumi.Input<
    List<GetServiceTemplateSpecContainerEnvValueFromSecretKeyRef>
  >
  secretKeyReves,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretKeyReves':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerEnvValueFromSecretKeyRef>,
            List<Map<String, dynamic>>
          >(
            secretKeyReves,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerEnvValueFromSecretKeyRef,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretKeyReves: pulumi.decodeInput(
        map['secretKeyReves'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerEnvValueFromSecretKeyRef.fromMap,
        ),
      ),
    );
  }
}
