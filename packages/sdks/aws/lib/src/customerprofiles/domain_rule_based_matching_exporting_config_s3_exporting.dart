// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainRuleBasedMatchingExportingConfigS3Exporting({
  /// The name of the S3 bucket where Identity Resolution Jobs write result files.
  required final pulumi.Input<String> s3BucketName,

  /// The S3 key name of the location where Identity Resolution Jobs write result files.
  final pulumi.Input<String?>? s3KeyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3BucketName': s3BucketName,
      's3KeyName': ?s3KeyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3BucketName: pulumi.decodeInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3KeyName: pulumi.decodeOptionalInput(
        map['s3KeyName'],
        pulumi.decodeString,
      ),
    );
  }
}
