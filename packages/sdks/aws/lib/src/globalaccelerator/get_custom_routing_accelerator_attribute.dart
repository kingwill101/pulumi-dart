// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomRoutingAcceleratorAttribute({
  /// Whether flow logs are enabled.
  required final pulumi.Input<bool> flowLogsEnabled,

  /// Name of the Amazon S3 bucket for the flow logs.
  required final pulumi.Input<String> flowLogsS3Bucket,

  /// Prefix for the location in the Amazon S3 bucket for the flow logs.
  required final pulumi.Input<String> flowLogsS3Prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flowLogsEnabled': flowLogsEnabled,
      'flowLogsS3Bucket': flowLogsS3Bucket,
      'flowLogsS3Prefix': flowLogsS3Prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flowLogsEnabled: pulumi.decodeInput(
        map['flowLogsEnabled'],
        pulumi.decodeBool,
      ),
      flowLogsS3Bucket: pulumi.decodeInput(
        map['flowLogsS3Bucket'],
        pulumi.decodeString,
      ),
      flowLogsS3Prefix: pulumi.decodeInput(
        map['flowLogsS3Prefix'],
        pulumi.decodeString,
      ),
    );
  }
}
