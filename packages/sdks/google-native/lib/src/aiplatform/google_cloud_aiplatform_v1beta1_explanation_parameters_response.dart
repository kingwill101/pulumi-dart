// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_examples_response.dart';
import 'google_cloud_aiplatform_v1beta1_integrated_gradients_attribution_response.dart';
import 'google_cloud_aiplatform_v1beta1_sampled_shapley_attribution_response.dart';
import 'google_cloud_aiplatform_v1beta1_xrai_attribution_response.dart';

/// Parameters to configure explaining for Model's predictions.
class const GoogleCloudAiplatformV1beta1ExplanationParametersResponse({
  /// Example-based explanations that returns the nearest neighbors from the provided dataset.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1ExamplesResponse>
  examples,

  /// An attribution method that computes Aumann-Shapley values taking advantage of the model's fully differentiable structure. Refer to this paper for more details: https://arxiv.org/abs/1703.01365
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1IntegratedGradientsAttributionResponse
  >
  integratedGradientsAttribution,

  /// If populated, only returns attributions that have output_index contained in output_indices. It must be an ndarray of integers, with the same shape of the output it's explaining. If not populated, returns attributions for top_k indices of outputs. If neither top_k nor output_indices is populated, returns the argmax index of the outputs. Only applicable to Models that predict multiple outputs (e,g, multi-class Models that predict multiple classes).
  required final pulumi.Input<List<dynamic>> outputIndices,

  /// An attribution method that approximates Shapley values for features that contribute to the label being predicted. A sampling strategy is used to approximate the value rather than considering all subsets of features. Refer to this paper for model details: https://arxiv.org/abs/1306.4265.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1SampledShapleyAttributionResponse
  >
  sampledShapleyAttribution,

  /// If populated, returns attributions for top K indices of outputs (defaults to 1). Only applies to Models that predicts more than one outputs (e,g, multi-class Models). When set to -1, returns explanations for all outputs.
  required final pulumi.Input<int> topK,

  /// An attribution method that redistributes Integrated Gradients attribution to segmented regions, taking advantage of the model's fully differentiable structure. Refer to this paper for more details: https://arxiv.org/abs/1906.02825 XRAI currently performs better on natural images, like a picture of a house or an animal. If the images are taken in artificial environments, like a lab or manufacturing line, or from diagnostic equipment, like x-rays or quality-control cameras, use Integrated Gradients instead.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1XraiAttributionResponse
  >
  xraiAttribution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'examples':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ExamplesResponse,
            Map<String, dynamic>
          >(examples, (value) => value.toMap()),
      'integratedGradientsAttribution':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1IntegratedGradientsAttributionResponse,
            Map<String, dynamic>
          >(integratedGradientsAttribution, (value) => value.toMap()),
      'outputIndices': outputIndices,
      'sampledShapleyAttribution':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1SampledShapleyAttributionResponse,
            Map<String, dynamic>
          >(sampledShapleyAttribution, (value) => value.toMap()),
      'topK': topK,
      'xraiAttribution':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1XraiAttributionResponse,
            Map<String, dynamic>
          >(xraiAttribution, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      examples: pulumi.decodeObjectInput(
        map['examples'],
        GoogleCloudAiplatformV1beta1ExamplesResponse.fromMap,
      ),
      integratedGradientsAttribution: pulumi.decodeObjectInput(
        map['integratedGradientsAttribution'],
        GoogleCloudAiplatformV1beta1IntegratedGradientsAttributionResponse
            .fromMap,
      ),
      outputIndices: pulumi.decodeInput(
        map['outputIndices'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      sampledShapleyAttribution: pulumi.decodeObjectInput(
        map['sampledShapleyAttribution'],
        GoogleCloudAiplatformV1beta1SampledShapleyAttributionResponse.fromMap,
      ),
      topK: pulumi.decodeInput(map['topK'], pulumi.decodeInt),
      xraiAttribution: pulumi.decodeObjectInput(
        map['xraiAttribution'],
        GoogleCloudAiplatformV1beta1XraiAttributionResponse.fromMap,
      ),
    );
  }
}
