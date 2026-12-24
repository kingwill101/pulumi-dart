// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultiRegionAccessPointDetailsRegion({
  /// Name of the associated bucket for the Region.
  required final pulumi.Input<String> bucket,

  /// AWS account ID that owns the Amazon S3 bucket that's associated with this Multi-Region Access Point.
  final pulumi.Input<String?>? bucketAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'bucketAccountId': ?bucketAccountId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      bucketAccountId: pulumi.decodeOptionalInput(
        map['bucketAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
