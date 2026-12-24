import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum TargetHealthReasonEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  elbInitialHealthChecking("Elb.InitialHealthChecking"),
  elbInternalError("Elb.InternalError"),
  elbRegistrationInProgress("Elb.RegistrationInProgress"),
  targetDeregistrationInProgress("Target.DeregistrationInProgress"),
  targetFailedHealthChecks("Target.FailedHealthChecks"),
  targetHealthCheckDisabled("Target.HealthCheckDisabled"),
  targetInvalidState("Target.InvalidState"),
  targetIpUnusable("Target.IpUnusable"),
  targetNotInUse("Target.NotInUse"),
  targetNotRegistered("Target.NotRegistered"),
  targetResponseCodeMismatch("Target.ResponseCodeMismatch"),
  targetTimeout("Target.Timeout");

  static TargetHealthReasonEnum fromValue(String value) => switch (value) {
    "Elb.InitialHealthChecking" => .elbInitialHealthChecking,
    "Elb.InternalError" => .elbInternalError,
    "Elb.RegistrationInProgress" => .elbRegistrationInProgress,
    "Target.DeregistrationInProgress" => .targetDeregistrationInProgress,
    "Target.FailedHealthChecks" => .targetFailedHealthChecks,
    "Target.HealthCheckDisabled" => .targetHealthCheckDisabled,
    "Target.InvalidState" => .targetInvalidState,
    "Target.IpUnusable" => .targetIpUnusable,
    "Target.NotInUse" => .targetNotInUse,
    "Target.NotRegistered" => .targetNotRegistered,
    "Target.ResponseCodeMismatch" => .targetResponseCodeMismatch,
    "Target.Timeout" => .targetTimeout,
    _ => throw ArgumentError('Unknown TargetHealthReasonEnum value: $value'),
  };
}
