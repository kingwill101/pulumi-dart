// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DocumentClassifierInputDataConfigAugmentedManifest({
  /// Location of annotation files.
  final pulumi.Input<String?>? annotationDataS3Uri,

  /// The JSON attribute that contains the annotations for the training documents.
  required final pulumi.Input<List<String>> attributeNames,

  /// Type of augmented manifest.
  /// One of `PLAIN_TEXT_DOCUMENT` or `SEMI_STRUCTURED_DOCUMENT`.
  final pulumi.Input<String?>? documentType,

  /// Location of augmented manifest file.
  required final pulumi.Input<String> s3Uri,

  /// Location of source PDF files.
  final pulumi.Input<String?>? sourceDocumentsS3Uri,

  /// Purpose of data in augmented manifest.
  /// One of `TRAIN` or `TEST`.
  final pulumi.Input<String?>? split,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationDataS3Uri': ?annotationDataS3Uri,
      'attributeNames': attributeNames,
      'documentType': ?documentType,
      's3Uri': s3Uri,
      'sourceDocumentsS3Uri': ?sourceDocumentsS3Uri,
      'split': ?split,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationDataS3Uri: pulumi.decodeOptionalInput(
        map['annotationDataS3Uri'],
        pulumi.decodeString,
      ),
      attributeNames: pulumi.decodeInput(
        map['attributeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      documentType: pulumi.decodeOptionalInput(
        map['documentType'],
        pulumi.decodeString,
      ),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
      sourceDocumentsS3Uri: pulumi.decodeOptionalInput(
        map['sourceDocumentsS3Uri'],
        pulumi.decodeString,
      ),
      split: pulumi.decodeOptionalInput(map['split'], pulumi.decodeString),
    );
  }
}
