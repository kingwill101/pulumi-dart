import 'package:pulumi/pulumi.dart' as pulumi;

/// Canonical code of the condition.
enum StatusConditionCanonicalCodeContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  ok("OK"),
  cancelled("CANCELLED"),
  unknown("UNKNOWN"),
  invalidArgument("INVALID_ARGUMENT"),
  deadlineExceeded("DEADLINE_EXCEEDED"),
  notFound("NOT_FOUND"),
  alreadyExists("ALREADY_EXISTS"),
  permissionDenied("PERMISSION_DENIED"),
  unauthenticated("UNAUTHENTICATED"),
  resourceExhausted("RESOURCE_EXHAUSTED"),
  failedPrecondition("FAILED_PRECONDITION"),
  aborted("ABORTED"),
  outOfRange("OUT_OF_RANGE"),
  unimplemented("UNIMPLEMENTED"),
  internal("INTERNAL"),
  unavailable("UNAVAILABLE"),
  dataLoss("DATA_LOSS");

  static StatusConditionCanonicalCodeContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "OK" => .ok,
        "CANCELLED" => .cancelled,
        "UNKNOWN" => .unknown,
        "INVALID_ARGUMENT" => .invalidArgument,
        "DEADLINE_EXCEEDED" => .deadlineExceeded,
        "NOT_FOUND" => .notFound,
        "ALREADY_EXISTS" => .alreadyExists,
        "PERMISSION_DENIED" => .permissionDenied,
        "UNAUTHENTICATED" => .unauthenticated,
        "RESOURCE_EXHAUSTED" => .resourceExhausted,
        "FAILED_PRECONDITION" => .failedPrecondition,
        "ABORTED" => .aborted,
        "OUT_OF_RANGE" => .outOfRange,
        "UNIMPLEMENTED" => .unimplemented,
        "INTERNAL" => .internal,
        "UNAVAILABLE" => .unavailable,
        "DATA_LOSS" => .dataLoss,
        _ => throw ArgumentError(
          'Unknown StatusConditionCanonicalCodeContainerV1beta1 value: $value',
        ),
      };
}
