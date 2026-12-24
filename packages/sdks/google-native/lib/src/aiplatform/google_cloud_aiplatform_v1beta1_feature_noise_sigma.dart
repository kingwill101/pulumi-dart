// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_feature_noise_sigma_noise_sigma_for_feature.dart';

/// Noise sigma by features. Noise sigma represents the standard deviation of the gaussian kernel that will be used to add noise to interpolated inputs prior to computing gradients.
class const GoogleCloudAiplatformV1beta1FeatureNoiseSigma({
  /// Noise sigma per feature. No noise is added to features that are not set.
  final pulumi.Input<
    List<GoogleCloudAiplatformV1beta1FeatureNoiseSigmaNoiseSigmaForFeature>?
  >?
  noiseSigma,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'noiseSigma':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GoogleCloudAiplatformV1beta1FeatureNoiseSigmaNoiseSigmaForFeature
            >,
            List<Map<String, dynamic>>
          >(
            noiseSigma,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1FeatureNoiseSigmaNoiseSigmaForFeature,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      noiseSigma: pulumi.decodeOptionalInput(
        map['noiseSigma'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1FeatureNoiseSigmaNoiseSigmaForFeature
              .fromMap,
        ),
      ),
    );
  }
}
