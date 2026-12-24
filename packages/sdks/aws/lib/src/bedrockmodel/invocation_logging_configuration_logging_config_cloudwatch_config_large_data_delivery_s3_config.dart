// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InvocationLoggingConfigurationLoggingConfigCloudwatchConfigLargeDataDeliveryS3Config({
  /// S3 bucket name.
  required final pulumi.Input<String> bucketName,

  /// S3 prefix.
  final pulumi.Input<String?>? keyPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketName': bucketName, 'keyPrefix': ?keyPrefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      keyPrefix: pulumi.decodeOptionalInput(
        map['keyPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
