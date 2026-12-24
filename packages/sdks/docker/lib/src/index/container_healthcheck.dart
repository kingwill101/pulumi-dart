// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerHealthcheck({
  /// Time between running the check (ms|s|m|h). Defaults to `0s`.
  final pulumi.Input<String?>? interval,

  /// Consecutive failures needed to report unhealthy. Defaults to `0`.
  final pulumi.Input<int?>? retries,

  /// Interval before the healthcheck starts (ms|s|m|h). Defaults to `0s`.
  final pulumi.Input<String?>? startInterval,

  /// Start period for the container to initialize before counting retries towards unstable (ms|s|m|h). Defaults to `0s`.
  final pulumi.Input<String?>? startPeriod,

  /// Command to run to check health. For example, to run `curl -f localhost/health` set the command to be `["CMD", "curl", "-f", "localhost/health"]`. It works in the same way, and has the same default values, as the HEALTHCHECK Dockerfile instruction set by the service's Docker image. Your Compose file can override the values set in the Dockerfile.
  final pulumi.Input<List<String>?>? tests,

  /// Maximum time to allow one check to run (ms|s|m|h). Defaults to `0s`.
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interval': ?interval,
      'retries': ?retries,
      'startInterval': ?startInterval,
      'startPeriod': ?startPeriod,
      'tests': ?tests,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interval: pulumi.decodeOptionalInput(
        map['interval'],
        pulumi.decodeString,
      ),
      retries: pulumi.decodeOptionalInput(map['retries'], pulumi.decodeInt),
      startInterval: pulumi.decodeOptionalInput(
        map['startInterval'],
        pulumi.decodeString,
      ),
      startPeriod: pulumi.decodeOptionalInput(
        map['startPeriod'],
        pulumi.decodeString,
      ),
      tests: pulumi.decodeOptionalInput(
        map['tests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
