// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledQueryRecentlyFailedRunErrorReportLocationS3ReportLocation({
  /// S3 bucket name.
  final pulumi.Input<String?>? bucketName,

  /// S3 key.
  final pulumi.Input<String?>? objectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'objectKey': ?objectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      objectKey: pulumi.decodeOptionalInput(
        map['objectKey'],
        pulumi.decodeString,
      ),
    );
  }
}
