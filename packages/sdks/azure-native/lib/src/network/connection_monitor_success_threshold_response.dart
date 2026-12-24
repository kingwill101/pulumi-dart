// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the threshold for declaring a test successful.
class const ConnectionMonitorSuccessThresholdResponse({
  /// The maximum percentage of failed checks permitted for a test to evaluate as successful.
  final pulumi.Input<int?>? checksFailedPercent,

  /// The maximum round-trip time in milliseconds permitted for a test to evaluate as successful.
  final pulumi.Input<double?>? roundTripTimeMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checksFailedPercent': ?checksFailedPercent,
      'roundTripTimeMs': ?roundTripTimeMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checksFailedPercent: pulumi.decodeOptionalInput(
        map['checksFailedPercent'],
        pulumi.decodeInt,
      ),
      roundTripTimeMs: pulumi.decodeOptionalInput(
        map['roundTripTimeMs'],
        pulumi.decodeNumber,
      ),
    );
  }
}
