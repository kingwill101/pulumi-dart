// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_template_spec_container_env_from_config_map_ref_local_object_reference.dart';

class const ServiceTemplateSpecContainerEnvFromConfigMapRef({
  /// The ConfigMap to select from.
  /// Structure is documented below.
  final pulumi.Input<
    ServiceTemplateSpecContainerEnvFromConfigMapRefLocalObjectReference?
  >?
  localObjectReference,

  /// Specify whether the ConfigMap must be defined
  final pulumi.Input<bool?>? optional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localObjectReference':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateSpecContainerEnvFromConfigMapRefLocalObjectReference,
            Map<String, dynamic>
          >(localObjectReference, (value) => value.toMap()),
      'optional': ?optional,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localObjectReference: pulumi.decodeOptionalObjectInput(
        map['localObjectReference'],
        ServiceTemplateSpecContainerEnvFromConfigMapRefLocalObjectReference
            .fromMap,
      ),
      optional: pulumi.decodeOptionalInput(map['optional'], pulumi.decodeBool),
    );
  }
}
