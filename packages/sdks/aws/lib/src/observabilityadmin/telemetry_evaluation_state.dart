// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_evaluation_timeouts.dart';

/// Input properties used for looking up and filtering TelemetryEvaluation resources.
class const TelemetryEvaluationState({
  /// Whether to start telemetry evaluation in all AWS Regions where CloudWatch Observability Admin is available. The current region becomes the home region. Mutually exclusive with `regions`.
  final pulumi.Input<bool?>? allRegions,

  /// Reason for the failure status. Only populated if `status` is `FAILED_START` or `FAILED_STOP`.
  final pulumi.Input<String?>? failureReason,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of AWS Regions to include in multi-region telemetry evaluation. The current region is always implicitly included. Mutually exclusive with `allRegions`.
  final pulumi.Input<List<String>?>? regions,

  /// Onboarding status of the telemetry config feature. Valid values: `NOT_STARTED`, `STARTING`, `FAILED_START`, `RUNNING`, `STOPPING`, `FAILED_STOP`, `STOPPED`.
  final pulumi.Input<String?>? status,
  final pulumi.Input<TelemetryEvaluationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allRegions': ?allRegions,
      'failureReason': ?failureReason,
      'region': ?region,
      'regions': ?regions,
      'status': ?status,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryEvaluationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allRegions: pulumi.decodeOptionalInput(
        map['allRegions'],
        pulumi.decodeBool,
      ),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        TelemetryEvaluationTimeouts.fromMap,
      ),
    );
  }
}
