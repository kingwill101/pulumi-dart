// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Noise sigma for a single feature.
class const GoogleCloudAiplatformV1beta1FeatureNoiseSigmaNoiseSigmaForFeatureResponse({
  /// The name of the input feature for which noise sigma is provided. The features are defined in explanation metadata inputs.
  required final pulumi.Input<String> name,

  /// This represents the standard deviation of the Gaussian kernel that will be used to add noise to the feature prior to computing gradients. Similar to noise_sigma but represents the noise added to the current feature. Defaults to 0.1.
  required final pulumi.Input<double> sigma,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'sigma': sigma};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sigma: pulumi.decodeInput(map['sigma'], pulumi.decodeNumber),
    );
  }
}
