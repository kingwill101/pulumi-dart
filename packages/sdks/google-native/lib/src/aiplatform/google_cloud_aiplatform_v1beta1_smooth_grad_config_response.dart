// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_feature_noise_sigma_response.dart';

/// Config for SmoothGrad approximation of gradients. When enabled, the gradients are approximated by averaging the gradients from noisy samples in the vicinity of the inputs. Adding noise can help improve the computed gradients. Refer to this paper for more details: https://arxiv.org/pdf/1706.03825.pdf
class const GoogleCloudAiplatformV1beta1SmoothGradConfigResponse({
  /// This is similar to noise_sigma, but provides additional flexibility. A separate noise sigma can be provided for each feature, which is useful if their distributions are different. No noise is added to features that are not set. If this field is unset, noise_sigma will be used for all features.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1FeatureNoiseSigmaResponse
  >
  featureNoiseSigma,

  /// This is a single float value and will be used to add noise to all the features. Use this field when all features are normalized to have the same distribution: scale to range [0, 1], [-1, 1] or z-scoring, where features are normalized to have 0-mean and 1-variance. Learn more about [normalization](https://developers.google.com/machine-learning/data-prep/transform/normalization). For best results the recommended value is about 10% - 20% of the standard deviation of the input feature. Refer to section 3.2 of the SmoothGrad paper: https://arxiv.org/pdf/1706.03825.pdf. Defaults to 0.1. If the distribution is different per feature, set feature_noise_sigma instead for each feature.
  required final pulumi.Input<double> noiseSigma,

  /// The number of gradient samples to use for approximation. The higher this number, the more accurate the gradient is, but the runtime complexity increases by this factor as well. Valid range of its value is [1, 50]. Defaults to 3.
  required final pulumi.Input<int> noisySampleCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureNoiseSigma':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1FeatureNoiseSigmaResponse,
            Map<String, dynamic>
          >(featureNoiseSigma, (value) => value.toMap()),
      'noiseSigma': noiseSigma,
      'noisySampleCount': noisySampleCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureNoiseSigma: pulumi.decodeObjectInput(
        map['featureNoiseSigma'],
        GoogleCloudAiplatformV1beta1FeatureNoiseSigmaResponse.fromMap,
      ),
      noiseSigma: pulumi.decodeInput(map['noiseSigma'], pulumi.decodeNumber),
      noisySampleCount: pulumi.decodeInput(
        map['noisySampleCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
