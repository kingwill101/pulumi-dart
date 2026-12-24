// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'env_var_source.dart';

/// EnvVar represents an environment variable present in a Container.
class const EnvVar({
  /// Name of the environment variable.
  required final pulumi.Input<String> name,

  /// Value of the environment variable. Defaults to "". Variable references are not supported in Cloud Run.
  final pulumi.Input<String?>? value,

  /// Source for the environment variable's value. Only supports secret_key_ref. Cannot be used if value is not empty.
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
