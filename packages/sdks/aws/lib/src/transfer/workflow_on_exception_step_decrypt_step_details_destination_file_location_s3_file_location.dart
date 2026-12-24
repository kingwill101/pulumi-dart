// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowOnExceptionStepDecryptStepDetailsDestinationFileLocationS3FileLocation({
  /// S3 bucket for the customer input file.
  final pulumi.Input<String?>? bucket,

  /// Name assigned to the file when it was created in S3. You use the object key to retrieve the object.
  final pulumi.Input<String?>? key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': ?bucket, 'key': ?key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
    );
  }
}
