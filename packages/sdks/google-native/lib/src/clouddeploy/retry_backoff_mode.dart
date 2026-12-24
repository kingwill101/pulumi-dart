import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The pattern of how wait time will be increased. Default is linear. Backoff mode will be ignored if `wait` is 0.
enum RetryBackoffMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  backoffModeUnspecified("BACKOFF_MODE_UNSPECIFIED"),
  backoffModeLinear("BACKOFF_MODE_LINEAR"),
  backoffModeExponential("BACKOFF_MODE_EXPONENTIAL");

  static RetryBackoffMode fromValue(String value) => switch (value) {
    "BACKOFF_MODE_UNSPECIFIED" => .backoffModeUnspecified,
    "BACKOFF_MODE_LINEAR" => .backoffModeLinear,
    "BACKOFF_MODE_EXPONENTIAL" => .backoffModeExponential,
    _ => throw ArgumentError('Unknown RetryBackoffMode value: $value'),
  };
}
