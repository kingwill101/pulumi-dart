// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EntityRecognizerInputDataConfigDocuments({
  /// Specifies how the input files should be processed.
  /// One of `ONE_DOC_PER_LINE` or `ONE_DOC_PER_FILE`.
  final pulumi.Input<String?>? inputFormat,

  /// Location of training documents.
  required final pulumi.Input<String> s3Uri,
  final pulumi.Input<String?>? testS3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputFormat': ?inputFormat,
      's3Uri': s3Uri,
      'testS3Uri': ?testS3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputFormat: pulumi.decodeOptionalInput(
        map['inputFormat'],
        pulumi.decodeString,
      ),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
      testS3Uri: pulumi.decodeOptionalInput(
        map['testS3Uri'],
        pulumi.decodeString,
      ),
    );
  }
}
