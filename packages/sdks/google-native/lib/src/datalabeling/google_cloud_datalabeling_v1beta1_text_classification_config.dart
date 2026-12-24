// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datalabeling_v1beta1_sentiment_config.dart';

/// Config for text classification human labeling task.
class const GoogleCloudDatalabelingV1beta1TextClassificationConfig({
  /// Optional. If allow_multi_label is true, contributors are able to choose multiple labels for one text segment.
  final pulumi.Input<bool?>? allowMultiLabel,

  /// Annotation spec set resource name.
  required final pulumi.Input<String> annotationSpecSet,

  /// Optional. Configs for sentiment selection. We deprecate sentiment analysis in data labeling side as it is incompatible with uCAIP.
  final pulumi.Input<GoogleCloudDatalabelingV1beta1SentimentConfig?>?
  sentimentConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowMultiLabel': ?allowMultiLabel,
      'annotationSpecSet': annotationSpecSet,
      'sentimentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatalabelingV1beta1SentimentConfig,
            Map<String, dynamic>
          >(sentimentConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowMultiLabel: pulumi.decodeOptionalInput(
        map['allowMultiLabel'],
        pulumi.decodeBool,
      ),
      annotationSpecSet: pulumi.decodeInput(
        map['annotationSpecSet'],
        pulumi.decodeString,
      ),
      sentimentConfig: pulumi.decodeOptionalObjectInput(
        map['sentimentConfig'],
        GoogleCloudDatalabelingV1beta1SentimentConfig.fromMap,
      ),
    );
  }
}
