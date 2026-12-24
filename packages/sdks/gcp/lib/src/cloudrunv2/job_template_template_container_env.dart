// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_template_container_env_value_source.dart';

class const JobTemplateTemplateContainerEnv({
  /// Name of the environment variable. Must be a C_IDENTIFIER, and may not exceed 32768 characters.
  required final pulumi.Input<String> name,

  /// Literal value of the environment variable. Defaults to "" and the maximum allowed length is 32768 characters. Variable references are not supported in Cloud Run.
  final pulumi.Input<String?>? value,

  /// Source for the environment variable's value.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateTemplateContainerEnvValueSource?>? valueSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'value': ?value,
      'valueSource':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateTemplateContainerEnvValueSource,
            Map<String, dynamic>
          >(valueSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      valueSource: pulumi.decodeOptionalObjectInput(
        map['valueSource'],
        JobTemplateTemplateContainerEnvValueSource.fromMap,
      ),
    );
  }
}
