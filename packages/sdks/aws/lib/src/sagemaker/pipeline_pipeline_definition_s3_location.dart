// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelinePipelineDefinitionS3Location({
  /// Name of the S3 bucket.
  required final pulumi.Input<String> bucket,

  /// The object key (or key name) uniquely identifies the object in an S3 bucket.
  required final pulumi.Input<String> objectKey,

  /// Version ID of the pipeline definition file. If not specified, Amazon SageMaker AI will retrieve the latest version.
  final pulumi.Input<String?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'objectKey': objectKey,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      objectKey: pulumi.decodeInput(map['objectKey'], pulumi.decodeString),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
    );
  }
}
