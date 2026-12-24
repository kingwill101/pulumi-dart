// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metric limits set on an app.
class const SiteLimitsResponse({
  /// Maximum allowed disk size usage in MB.
  final pulumi.Input<double?>? maxDiskSizeInMb,

  /// Maximum allowed memory usage in MB.
  final pulumi.Input<double?>? maxMemoryInMb,

  /// Maximum allowed CPU usage percentage.
  final pulumi.Input<double?>? maxPercentageCpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxDiskSizeInMb': ?maxDiskSizeInMb,
      'maxMemoryInMb': ?maxMemoryInMb,
      'maxPercentageCpu': ?maxPercentageCpu,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxDiskSizeInMb: pulumi.decodeOptionalInput(
        map['maxDiskSizeInMb'],
        pulumi.decodeNumber,
      ),
      maxMemoryInMb: pulumi.decodeOptionalInput(
        map['maxMemoryInMb'],
        pulumi.decodeNumber,
      ),
      maxPercentageCpu: pulumi.decodeOptionalInput(
        map['maxPercentageCpu'],
        pulumi.decodeNumber,
      ),
    );
  }
}
