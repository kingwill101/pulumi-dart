// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_pool_template_container_env_value_source_secret_key_ref.dart';

class const GetWorkerPoolTemplateContainerEnvValueSource({
  /// Selects a secret and a specific version from Cloud Secret Manager.
  required final pulumi.Input<
    List<GetWorkerPoolTemplateContainerEnvValueSourceSecretKeyRef>
  >
  secretKeyReves,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretKeyReves':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateContainerEnvValueSourceSecretKeyRef>,
            List<Map<String, dynamic>>
          >(
            secretKeyReves,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateContainerEnvValueSourceSecretKeyRef,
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
          GetWorkerPoolTemplateContainerEnvValueSourceSecretKeyRef.fromMap,
        ),
      ),
    );
  }
}
