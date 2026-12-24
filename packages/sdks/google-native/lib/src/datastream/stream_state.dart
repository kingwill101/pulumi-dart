import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the stream.
enum StreamState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  notStarted("NOT_STARTED"),
  running("RUNNING"),
  paused("PAUSED"),
  maintenance("MAINTENANCE"),
  failed("FAILED"),
  failedPermanently("FAILED_PERMANENTLY"),
  starting("STARTING"),
  draining("DRAINING");

  static StreamState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "NOT_STARTED" => .notStarted,
    "RUNNING" => .running,
    "PAUSED" => .paused,
    "MAINTENANCE" => .maintenance,
    "FAILED" => .failed,
    "FAILED_PERMANENTLY" => .failedPermanently,
    "STARTING" => .starting,
    "DRAINING" => .draining,
    _ => throw ArgumentError('Unknown StreamState value: $value'),
  };
}
