// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_template_template_container_env_value_source_secret_key_ref.dart';

class const GetJobTemplateTemplateContainerEnvValueSource({
  /// Selects a secret and a specific version from Cloud Secret Manager.
  required final pulumi.Input<
    List<GetJobTemplateTemplateContainerEnvValueSourceSecretKeyRef>
  >
  secretKeyReves,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretKeyReves':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateContainerEnvValueSourceSecretKeyRef>,
            List<Map<String, dynamic>>
          >(
            secretKeyReves,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateContainerEnvValueSourceSecretKeyRef,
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
          GetJobTemplateTemplateContainerEnvValueSourceSecretKeyRef.fromMap,
        ),
      ),
    );
  }
}
