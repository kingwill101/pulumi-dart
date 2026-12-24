// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'env_var_source.dart';

/// EnvVar represents an environment variable present in a Container.
class const EnvVar({
  /// Name of the environment variable. May consist of any printable ASCII characters except '='.
  required final pulumi.Input<String> name,

  /// Variable references $(VAR_NAME) are expanded using the previously defined environment variables in the container and any service environment variables. If a variable cannot be resolved, the reference in the input string will be unchanged. Double $$ are reduced to a single $, which allows for escaping the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the string literal "$(VAR_NAME)". Escaped references will never be expanded, regardless of whether the variable exists or not. Defaults to "".
  final pulumi.Input<String?>? value,

  /// Source for the environment variable's value. Cannot be used if value is not empty.
  final pulumi.Input<EnvVarSource?>? valueFrom,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'value': ?value,
      'valueFrom':
          ?pulumi.Input.mapOptionalInputValue<
            EnvVarSource,
            Map<String, dynamic>
          >(valueFrom, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      valueFrom: pulumi.decodeOptionalObjectInput(
        map['valueFrom'],
        EnvVarSource.fromMap,
      ),
    );
  }
}
