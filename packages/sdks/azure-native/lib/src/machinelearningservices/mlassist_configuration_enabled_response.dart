// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Labeling MLAssist configuration definition when MLAssist is enabled
class const MLAssistConfigurationEnabledResponse({
  /// [Required] AML compute binding used in inferencing.
  required final pulumi.Input<String> inferencingComputeBinding,

  /// Expected value is 'Enabled'.
  required final pulumi.Input<String> mlAssist,

  /// [Required] AML compute binding used in training.
  required final pulumi.Input<String> trainingComputeBinding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inferencingComputeBinding': inferencingComputeBinding,
      'mlAssist': mlAssist,
      'trainingComputeBinding': trainingComputeBinding,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inferencingComputeBinding: pulumi.decodeInput(
        map['inferencingComputeBinding'],
        pulumi.decodeString,
      ),
      mlAssist: pulumi.decodeInput(map['mlAssist'], pulumi.decodeString),
      trainingComputeBinding: pulumi.decodeInput(
        map['trainingComputeBinding'],
        pulumi.decodeString,
      ),
    );
  }
}
