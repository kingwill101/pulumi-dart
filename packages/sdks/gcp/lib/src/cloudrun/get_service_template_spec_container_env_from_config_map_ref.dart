// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_spec_container_env_from_config_map_ref_local_object_reference.dart';

class const GetServiceTemplateSpecContainerEnvFromConfigMapRef({
  /// The ConfigMap to select from.
  required final pulumi.Input<
    List<GetServiceTemplateSpecContainerEnvFromConfigMapRefLocalObjectReference>
  >
  localObjectReferences,

  /// Specify whether the ConfigMap must be defined
  required final pulumi.Input<bool> optional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localObjectReferences':
          pulumi.Input.mapInputValue<
            List<
              GetServiceTemplateSpecContainerEnvFromConfigMapRefLocalObjectReference
            >,
            List<Map<String, dynamic>>
          >(
            localObjectReferences,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerEnvFromConfigMapRefLocalObjectReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'optional': optional,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localObjectReferences: pulumi.decodeInput(
        map['localObjectReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerEnvFromConfigMapRefLocalObjectReference
              .fromMap,
        ),
      ),
      optional: pulumi.decodeInput(map['optional'], pulumi.decodeBool),
    );
  }
}
