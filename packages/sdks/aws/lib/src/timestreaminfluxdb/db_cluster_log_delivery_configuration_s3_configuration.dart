// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class DbClusterLogDeliveryConfigurationS3Configuration {
  /// Name of the S3 bucket to deliver logs to.
  final pulumi.Input<String> bucketName;
  /// Whether log delivery to the S3 bucket is enabled.
  final pulumi.Input<bool> enabled;

  /// Creates a new [DbClusterLogDeliveryConfigurationS3Configuration].
  /// [bucketName] Name of the S3 bucket to deliver logs to.
  /// [enabled] Whether log delivery to the S3 bucket is enabled.
  const DbClusterLogDeliveryConfigurationS3Configuration({
    required this.bucketName,
    required this.enabled,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'enabled': enabled,
    };
  }

  factory DbClusterLogDeliveryConfigurationS3Configuration.fromMap(Map<String, dynamic> map) {
    return DbClusterLogDeliveryConfigurationS3Configuration(
      bucketName: pulumi.Input.fromValue(map['bucketName'] as String),
      enabled: pulumi.Input.fromValue(map['enabled'] as bool),
    );
  }
}
