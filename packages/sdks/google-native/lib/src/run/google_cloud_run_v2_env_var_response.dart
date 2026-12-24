// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_env_var_source_response.dart';

/// EnvVar represents an environment variable present in a Container.
class const GoogleCloudRunV2EnvVarResponse({
  /// Name of the environment variable. Must not exceed 32768 characters.
  required final pulumi.Input<String> name,

  /// Variable references $(VAR_NAME) are expanded using the previous defined environment variables in the container and any route environment variables. If a variable cannot be resolved, the reference in the input string will be unchanged. The $(VAR_NAME) syntax can be escaped with a double $$, ie: $$(VAR_NAME). Escaped references will never be expanded, regardless of whether the variable exists or not. Defaults to "", and the maximum length is 32768 bytes.
  required final pulumi.Input<String> value,

  /// Source for the environment variable's value.
  required final pulumi.Input<GoogleCloudRunV2EnvVarSourceResponse> valueSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'value': value,
      'valueSource':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2EnvVarSourceResponse,
            Map<String, dynamic>
          >(valueSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      valueSource: pulumi.decodeObjectInput(
        map['valueSource'],
        GoogleCloudRunV2EnvVarSourceResponse.fromMap,
      ),
    );
  }
}
