// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanReportConfigurationReportOutputS3Configuration({
  /// Account ID of the S3 bucket owner.
  required final pulumi.Input<String> bucketOwner,

  /// S3 bucket path where reports will be stored.
  required final pulumi.Input<String> bucketPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketOwner': bucketOwner,
      'bucketPath': bucketPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketOwner: pulumi.decodeInput(map['bucketOwner'], pulumi.decodeString),
      bucketPath: pulumi.decodeInput(map['bucketPath'], pulumi.decodeString),
    );
  }
}
