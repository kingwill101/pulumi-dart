// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogDeliveryConfigurationLogConfigurationS3Configuration({
  /// The ARN of the S3 bucket to which the logs should be delivered.
  final pulumi.Input<String?>? bucketArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketArn': ?bucketArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketArn: pulumi.decodeOptionalInput(
        map['bucketArn'],
        pulumi.decodeString,
      ),
    );
  }
}
