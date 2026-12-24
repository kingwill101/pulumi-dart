// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_environment_config_execution_config.dart';
import 'batch_environment_config_peripherals_config.dart';

class const BatchEnvironmentConfig({
  /// Execution configuration for a workload.
  /// Structure is documented below.
  final pulumi.Input<BatchEnvironmentConfigExecutionConfig?>? executionConfig,

  /// Peripherals configuration that workload has access to.
  /// Structure is documented below.
  final pulumi.Input<BatchEnvironmentConfigPeripheralsConfig?>?
  peripheralsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BatchEnvironmentConfigExecutionConfig,
            Map<String, dynamic>
          >(executionConfig, (value) => value.toMap()),
      'peripheralsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BatchEnvironmentConfigPeripheralsConfig,
            Map<String, dynamic>
          >(peripheralsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionConfig: pulumi.decodeOptionalObjectInput(
        map['executionConfig'],
        BatchEnvironmentConfigExecutionConfig.fromMap,
      ),
      peripheralsConfig: pulumi.decodeOptionalObjectInput(
        map['peripheralsConfig'],
        BatchEnvironmentConfigPeripheralsConfig.fromMap,
      ),
    );
  }
}
