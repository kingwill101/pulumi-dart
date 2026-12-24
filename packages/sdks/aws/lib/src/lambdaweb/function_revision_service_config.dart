// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_revision_service_config_telemetry_config.dart';
import 'function_revision_service_config_telemetry_config_actual.dart';

class const FunctionRevisionServiceConfig({
  /// ARN of the Lambda network connector that gives the web function access to resources in a VPC. Specify the fully qualified ARN, including the connector version, which pins the revision to that version. Supported only with `HomeRegion` endpoints.
  final pulumi.Input<String?>? egressNetworkConnectorArn,

  /// Map of environment variable key-value pairs available to the web function at runtime.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// ARN of the IAM role that the web function assumes when it runs. The trust principal must be `lambda.amazonaws.com`.
  required final pulumi.Input<String> executionRoleArn,

  /// Maximum number of concurrent requests handled per execution environment. The default is `64`.
  final pulumi.Input<int?>? maxConcurrencyPerEnvironment,

  /// Telemetry configuration for the web function. See `service_config.telemetry_config` Block below.
  final pulumi.Input<FunctionRevisionServiceConfigTelemetryConfig?>?
  telemetryConfig,

  /// Actual deployed telemetry configuration.
  final pulumi.Input<List<FunctionRevisionServiceConfigTelemetryConfigActual>?>?
  telemetryConfigActuals,

  /// Amount of time (in seconds) that Lambda allows the web function to run before stopping it. The default is `30`.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressNetworkConnectorArn': ?egressNetworkConnectorArn,
      'environmentVariables': ?environmentVariables,
      'executionRoleArn': executionRoleArn,
      'maxConcurrencyPerEnvironment': ?maxConcurrencyPerEnvironment,
      'telemetryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionRevisionServiceConfigTelemetryConfig,
            Map<String, dynamic>
          >(telemetryConfig, (value) => value.toMap()),
      'telemetryConfigActuals':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionRevisionServiceConfigTelemetryConfigActual>,
            List<Map<String, dynamic>>
          >(
            telemetryConfigActuals,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionRevisionServiceConfigTelemetryConfigActual,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressNetworkConnectorArn: pulumi.decodeOptionalInput(
        map['egressNetworkConnectorArn'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      executionRoleArn: pulumi.decodeInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      maxConcurrencyPerEnvironment: pulumi.decodeOptionalInput(
        map['maxConcurrencyPerEnvironment'],
        pulumi.decodeInt,
      ),
      telemetryConfig: pulumi.decodeOptionalObjectInput(
        map['telemetryConfig'],
        FunctionRevisionServiceConfigTelemetryConfig.fromMap,
      ),
      telemetryConfigActuals: pulumi.decodeOptionalInput(
        map['telemetryConfigActuals'],
        (value) => pulumi.decodeObjectList(
          value,
          FunctionRevisionServiceConfigTelemetryConfigActual.fromMap,
        ),
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
