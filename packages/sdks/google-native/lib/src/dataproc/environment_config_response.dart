// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_config_response.dart';
import 'peripherals_config_response.dart';

/// Environment configuration for a workload.
class const EnvironmentConfigResponse({
  /// Optional. Execution configuration for a workload.
  required final pulumi.Input<ExecutionConfigResponse> executionConfig,

  /// Optional. Peripherals configuration that workload has access to.
  required final pulumi.Input<PeripheralsConfigResponse> peripheralsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionConfig':
          pulumi.Input.mapInputValue<
            ExecutionConfigResponse,
            Map<String, dynamic>
          >(executionConfig, (value) => value.toMap()),
      'peripheralsConfig':
          pulumi.Input.mapInputValue<
            PeripheralsConfigResponse,
            Map<String, dynamic>
          >(peripheralsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionConfig: pulumi.decodeObjectInput(
        map['executionConfig'],
        ExecutionConfigResponse.fromMap,
      ),
      peripheralsConfig: pulumi.decodeObjectInput(
        map['peripheralsConfig'],
        PeripheralsConfigResponse.fromMap,
      ),
    );
  }
}
