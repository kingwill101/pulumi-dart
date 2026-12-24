// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_spec_container_env_value_from.dart';

class const GetServiceTemplateSpecContainerEnv({
  /// Name must be unique within a Google Cloud project and region.
  /// Is required when creating resources. Name is primarily intended
  /// for creation idempotence and configuration definition. Cannot be updated.
  /// More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
  required final pulumi.Input<String> name,

  /// Defaults to "".
  required final pulumi.Input<String> value,

  /// Source for the environment variable's value. Only supports secret_key_ref.
  required final pulumi.Input<List<GetServiceTemplateSpecContainerEnvValueFrom>>
  valueFroms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'value': value,
      'valueFroms':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerEnvValueFrom>,
            List<Map<String, dynamic>>
          >(
            valueFroms,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerEnvValueFrom,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      valueFroms: pulumi.decodeInput(
        map['valueFroms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerEnvValueFrom.fromMap,
        ),
      ),
    );
  }
}
