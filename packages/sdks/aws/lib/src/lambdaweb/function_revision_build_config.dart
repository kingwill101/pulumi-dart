// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_revision_build_config_code_config.dart';
import 'function_revision_build_config_runtime_config.dart';

class const FunctionRevisionBuildConfig({
  /// Code configuration. See `build_config.code_config` Block below.
  required final pulumi.Input<FunctionRevisionBuildConfigCodeConfig> codeConfig,

  /// Runtime configuration for the revision. See `build_config.runtime_config` Block below.
  required final pulumi.Input<FunctionRevisionBuildConfigRuntimeConfig>
  runtimeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeConfig':
          pulumi.Input.mapInputValue<
            FunctionRevisionBuildConfigCodeConfig,
            Map<String, dynamic>
          >(codeConfig, (value) => value.toMap()),
      'runtimeConfig':
          pulumi.Input.mapInputValue<
            FunctionRevisionBuildConfigRuntimeConfig,
            Map<String, dynamic>
          >(runtimeConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeConfig: pulumi.decodeObjectInput(
        map['codeConfig'],
        FunctionRevisionBuildConfigCodeConfig.fromMap,
      ),
      runtimeConfig: pulumi.decodeObjectInput(
        map['runtimeConfig'],
        FunctionRevisionBuildConfigRuntimeConfig.fromMap,
      ),
    );
  }
}
