import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the stream.
enum StreamStateDatastreamV1alpha1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  created("CREATED"),
  running("RUNNING"),
  paused("PAUSED"),
  maintenance("MAINTENANCE"),
  failed("FAILED"),
  failedPermanently("FAILED_PERMANENTLY"),
  starting("STARTING"),
  draining("DRAINING");

  static StreamStateDatastreamV1alpha1 fromValue(String value) =>
      switch (value) {
        "STATE_UNSPECIFIED" => .stateUnspecified,
        "CREATED" => .created,
        "RUNNING" => .running,
        "PAUSED" => .paused,
        "MAINTENANCE" => .maintenance,
        "FAILED" => .failed,
        "FAILED_PERMANENTLY" => .failedPermanently,
        "STARTING" => .starting,
        "DRAINING" => .draining,
        _ => throw ArgumentError(
          'Unknown StreamStateDatastreamV1alpha1 value: $value',
        ),
      };
}
