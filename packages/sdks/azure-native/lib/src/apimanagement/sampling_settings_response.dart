// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sampling settings for Diagnostic.
class const SamplingSettingsResponse({
  /// Rate of sampling for fixed-rate sampling.
  final pulumi.Input<double?>? percentage,

  /// Sampling type.
  final pulumi.Input<String?>? samplingType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentage': ?percentage,
      'samplingType': ?samplingType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentage: pulumi.decodeOptionalInput(
        map['percentage'],
        pulumi.decodeNumber,
      ),
      samplingType: pulumi.decodeOptionalInput(
        map['samplingType'],
        pulumi.decodeString,
      ),
    );
  }
}
