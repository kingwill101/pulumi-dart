// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_spec_container_env_from_config_map_ref.dart';
import 'get_service_template_spec_container_env_from_secret_ref.dart';

class const GetServiceTemplateSpecContainerEnvFrom({
  /// The ConfigMap to select from.
  required final pulumi.Input<
    List<GetServiceTemplateSpecContainerEnvFromConfigMapRef>
  >
  configMapReves,

  /// An optional identifier to prepend to each key in the ConfigMap.
  required final pulumi.Input<String> prefix,

  /// The Secret to select from.
  required final pulumi.Input<
    List<GetServiceTemplateSpecContainerEnvFromSecretRef>
  >
  secretReves,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configMapReves':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerEnvFromConfigMapRef>,
            List<Map<String, dynamic>>
          >(
            configMapReves,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerEnvFromConfigMapRef,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefix': prefix,
      'secretReves':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerEnvFromSecretRef>,
            List<Map<String, dynamic>>
          >(
            secretReves,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerEnvFromSecretRef,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configMapReves: pulumi.decodeInput(
        map['configMapReves'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerEnvFromConfigMapRef.fromMap,
        ),
      ),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      secretReves: pulumi.decodeInput(
        map['secretReves'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerEnvFromSecretRef.fromMap,
        ),
      ),
    );
  }
}
