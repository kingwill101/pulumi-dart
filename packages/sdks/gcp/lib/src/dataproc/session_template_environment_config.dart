// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'session_template_environment_config_execution_config.dart';
import 'session_template_environment_config_peripherals_config.dart';

class const SessionTemplateEnvironmentConfig({
  /// Execution configuration for a workload.
  /// Structure is documented below.
  final pulumi.Input<SessionTemplateEnvironmentConfigExecutionConfig?>?
  executionConfig,

  /// Peripherals configuration that workload has access to.
  /// Structure is documented below.
  final pulumi.Input<SessionTemplateEnvironmentConfigPeripheralsConfig?>?
  peripheralsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SessionTemplateEnvironmentConfigExecutionConfig,
            Map<String, dynamic>
          >(executionConfig, (value) => value.toMap()),
      'peripheralsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SessionTemplateEnvironmentConfigPeripheralsConfig,
            Map<String, dynamic>
          >(peripheralsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionConfig: pulumi.decodeOptionalObjectInput(
        map['executionConfig'],
        SessionTemplateEnvironmentConfigExecutionConfig.fromMap,
      ),
      peripheralsConfig: pulumi.decodeOptionalObjectInput(
        map['peripheralsConfig'],
        SessionTemplateEnvironmentConfigPeripheralsConfig.fromMap,
      ),
    );
  }
}
