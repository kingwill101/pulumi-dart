// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'document_classifier_input_data_config_augmented_manifest.dart';

class const DocumentClassifierInputDataConfig({
  /// List of training datasets produced by Amazon SageMaker AI Ground Truth.
  /// Used if `dataFormat` is `AUGMENTED_MANIFEST`.
  /// See the `augmentedManifests` Configuration Block section below.
  final pulumi.Input<List<DocumentClassifierInputDataConfigAugmentedManifest>?>?
  augmentedManifests,

  /// The format for the training data.
  /// One of `COMPREHEND_CSV` or `AUGMENTED_MANIFEST`.
  final pulumi.Input<String?>? dataFormat,

  /// Delimiter between labels when training a multi-label classifier.
  /// Valid values are `|`, `~`, `!`, `@`, `#`, `$`, `%`, `^`, `*`, `-`, `_`, `+`, `=`, `\`, `:`, `;`, `&gt;`, `?`, `/`, `&lt;space&gt;`, and `&lt;tab&gt;`.
  /// Default is `|`.
  final pulumi.Input<String?>? labelDelimiter,

  /// Location of training documents.
  /// Used if `dataFormat` is `COMPREHEND_CSV`.
  final pulumi.Input<String?>? s3Uri,
  final pulumi.Input<String?>? testS3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'augmentedManifests':
          ?pulumi.Input.mapOptionalInputValue<
            List<DocumentClassifierInputDataConfigAugmentedManifest>,
            List<Map<String, dynamic>>
          >(
            augmentedManifests,
            (value) =>
                pulumi.Input.encodeList<
                  DocumentClassifierInputDataConfigAugmentedManifest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataFormat': ?dataFormat,
      'labelDelimiter': ?labelDelimiter,
      's3Uri': ?s3Uri,
      'testS3Uri': ?testS3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      augmentedManifests: pulumi.decodeOptionalInput(
        map['augmentedManifests'],
        (value) => pulumi.decodeObjectList(
          value,
          DocumentClassifierInputDataConfigAugmentedManifest.fromMap,
        ),
      ),
      dataFormat: pulumi.decodeOptionalInput(
        map['dataFormat'],
        pulumi.decodeString,
      ),
      labelDelimiter: pulumi.decodeOptionalInput(
        map['labelDelimiter'],
        pulumi.decodeString,
      ),
      s3Uri: pulumi.decodeOptionalInput(map['s3Uri'], pulumi.decodeString),
      testS3Uri: pulumi.decodeOptionalInput(
        map['testS3Uri'],
        pulumi.decodeString,
      ),
    );
  }
}
