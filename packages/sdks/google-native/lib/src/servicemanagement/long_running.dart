// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes settings to use when generating API methods that use the long-running operation pattern. All default values below are from those used in the client library generators (e.g. [Java](https://github.com/googleapis/gapic-generator-java/blob/04c2faa191a9b5a10b92392fe8482279c4404803/src/main/java/com/google/api/generator/gapic/composer/common/RetrySettingsComposer.java)).
class const LongRunning({
  /// Initial delay after which the first poll request will be made. Default value: 5 seconds.
  final pulumi.Input<String?>? initialPollDelay,

  /// Maximum time between two subsequent poll requests. Default value: 45 seconds.
  final pulumi.Input<String?>? maxPollDelay,

  /// Multiplier to gradually increase delay between subsequent polls until it reaches max_poll_delay. Default value: 1.5.
  final pulumi.Input<double?>? pollDelayMultiplier,

  /// Total polling timeout. Default value: 5 minutes.
  final pulumi.Input<String?>? totalPollTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialPollDelay': ?initialPollDelay,
      'maxPollDelay': ?maxPollDelay,
      'pollDelayMultiplier': ?pollDelayMultiplier,
      'totalPollTimeout': ?totalPollTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialPollDelay: pulumi.decodeOptionalInput(
        map['initialPollDelay'],
        pulumi.decodeString,
      ),
      maxPollDelay: pulumi.decodeOptionalInput(
        map['maxPollDelay'],
        pulumi.decodeString,
      ),
      pollDelayMultiplier: pulumi.decodeOptionalInput(
        map['pollDelayMultiplier'],
        pulumi.decodeNumber,
      ),
      totalPollTimeout: pulumi.decodeOptionalInput(
        map['totalPollTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
