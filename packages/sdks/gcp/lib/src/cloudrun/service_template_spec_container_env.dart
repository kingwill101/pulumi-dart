// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_template_spec_container_env_value_from.dart';

class const ServiceTemplateSpecContainerEnv({
  /// Name of the environment variable.
  final pulumi.Input<String?>? name,

  /// Defaults to "".
  final pulumi.Input<String?>? value,

  /// Source for the environment variable's value. Only supports secret_key_ref.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateSpecContainerEnvValueFrom?>? valueFrom,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'value': ?value,
      'valueFrom':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateSpecContainerEnvValueFrom,
            Map<String, dynamic>
          >(valueFrom, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      valueFrom: pulumi.decodeOptionalObjectInput(
        map['valueFrom'],
        ServiceTemplateSpecContainerEnvValueFrom.fromMap,
      ),
    );
  }
}
