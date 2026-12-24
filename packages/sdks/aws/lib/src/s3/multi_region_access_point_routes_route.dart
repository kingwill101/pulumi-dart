// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultiRegionAccessPointRoutesRoute({
  /// Name of the Amazon S3 bucket.
  required final pulumi.Input<String> bucket,

  /// AWS Region where the bucket is located.
  required final pulumi.Input<String> region,

  /// Traffic routing configuration. A value of `0` indicates a passive status (traffic will not be routed to the Region), and a value of `100` indicates an active status (traffic will be routed to the Region).
  required final pulumi.Input<int> trafficDialPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'region': region,
      'trafficDialPercentage': trafficDialPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      trafficDialPercentage: pulumi.decodeInput(
        map['trafficDialPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
