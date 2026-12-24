// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model sweeping and hyperparameter sweeping related settings.
class const ImageSweepSettingsResponse({
  /// Type of early termination policy.
  final pulumi.Input<dynamic>? earlyTermination,

  /// [Required] Type of the hyperparameter sampling algorithms.
  required final pulumi.Input<String> samplingAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'earlyTermination': ?earlyTermination,
      'samplingAlgorithm': samplingAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      earlyTermination: pulumi.decodeOptionalInput(
        map['earlyTermination'],
        (value) => value,
      ),
      samplingAlgorithm: pulumi.decodeInput(
        map['samplingAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
