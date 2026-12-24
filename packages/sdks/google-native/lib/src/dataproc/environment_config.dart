// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_config.dart';
import 'peripherals_config.dart';

/// Environment configuration for a workload.
class const EnvironmentConfig({
  /// Optional. Execution configuration for a workload.
  final pulumi.Input<ExecutionConfig?>? executionConfig,

  /// Optional. Peripherals configuration that workload has access to.
  final pulumi.Input<PeripheralsConfig?>? peripheralsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExecutionConfig,
            Map<String, dynamic>
          >(executionConfig, (value) => value.toMap()),
      'peripheralsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PeripheralsConfig,
            Map<String, dynamic>
          >(peripheralsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionConfig: pulumi.decodeOptionalObjectInput(
        map['executionConfig'],
        ExecutionConfig.fromMap,
      ),
      peripheralsConfig: pulumi.decodeOptionalObjectInput(
        map['peripheralsConfig'],
        PeripheralsConfig.fromMap,
      ),
    );
  }
}
