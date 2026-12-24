// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecordingConfigurationDestinationConfigurationS3({
  /// S3 bucket name where recorded videos will be stored.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> bucketName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketName': bucketName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
    );
  }
}
