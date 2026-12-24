// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketsBucket({
  /// Bucket ARN.
  required final pulumi.Input<String> bucketArn,

  /// Limits the response to buckets that are located in the specified AWS Region. The AWS Region must be expressed according to the AWS Region code.
  required final pulumi.Input<String> bucketRegion,

  /// Bucket creation date.
  required final pulumi.Input<String> creationDate,

  /// Bucket name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketArn': bucketArn,
      'bucketRegion': bucketRegion,
      'creationDate': creationDate,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketArn: pulumi.decodeInput(map['bucketArn'], pulumi.decodeString),
      bucketRegion: pulumi.decodeInput(
        map['bucketRegion'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
