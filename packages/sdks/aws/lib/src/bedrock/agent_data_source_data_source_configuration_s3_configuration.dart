// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceDataSourceConfigurationS3Configuration({
  /// ARN of the bucket that contains the data source.
  required final pulumi.Input<String> bucketArn,

  /// Bucket account owner ID for the S3 bucket.
  final pulumi.Input<String?>? bucketOwnerAccountId,

  /// List of S3 prefixes that define the object containing the data sources. For more information, see [Organizing objects using prefixes](https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-prefixes.html).
  final pulumi.Input<List<String>?>? inclusionPrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketArn': bucketArn,
      'bucketOwnerAccountId': ?bucketOwnerAccountId,
      'inclusionPrefixes': ?inclusionPrefixes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketArn: pulumi.decodeInput(map['bucketArn'], pulumi.decodeString),
      bucketOwnerAccountId: pulumi.decodeOptionalInput(
        map['bucketOwnerAccountId'],
        pulumi.decodeString,
      ),
      inclusionPrefixes: pulumi.decodeOptionalInput(
        map['inclusionPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
