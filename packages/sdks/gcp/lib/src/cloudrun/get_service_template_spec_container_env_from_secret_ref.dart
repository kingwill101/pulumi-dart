// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_spec_container_env_from_secret_ref_local_object_reference.dart';

class const GetServiceTemplateSpecContainerEnvFromSecretRef({
  /// The Secret to select from.
  required final pulumi.Input<
    List<GetServiceTemplateSpecContainerEnvFromSecretRefLocalObjectReference>
  >
  localObjectReferences,

  /// Specify whether the Secret must be defined
  required final pulumi.Input<bool> optional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localObjectReferences':
          pulumi.Input.mapInputValue<
            List<
              GetServiceTemplateSpecContainerEnvFromSecretRefLocalObjectReference
            >,
            List<Map<String, dynamic>>
          >(
            localObjectReferences,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerEnvFromSecretRefLocalObjectReference,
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
          GetServiceTemplateSpecContainerEnvFromSecretRefLocalObjectReference
              .fromMap,
        ),
      ),
      optional: pulumi.decodeInput(map['optional'], pulumi.decodeBool),
    );
  }
}
