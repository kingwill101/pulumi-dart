// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Attributes credit by computing the Aumann-Shapley value taking advantage of the model's fully differentiable structure. Refer to this paper for more details: https://arxiv.org/abs/1703.01365
class const GoogleCloudMlV1IntegratedGradientsAttributionResponse({
  /// Number of steps for approximating the path integral. A good value to start is 50 and gradually increase until the sum to diff property is met within the desired error range.
  required final pulumi.Input<int> numIntegralSteps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'numIntegralSteps': numIntegralSteps};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numIntegralSteps: pulumi.decodeInput(
        map['numIntegralSteps'],
        pulumi.decodeInt,
      ),
    );
  }
}
