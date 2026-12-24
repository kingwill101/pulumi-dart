// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomRoutingAcceleratorAttributes({
  /// Whether flow logs are enabled. Defaults to `false`. Valid values: `true`, `false`.
  final pulumi.Input<bool?>? flowLogsEnabled,

  /// Name of the Amazon S3 bucket for the flow logs. Required if `flowLogsEnabled` is `true`.
  final pulumi.Input<String?>? flowLogsS3Bucket,

  /// Prefix for the location in the Amazon S3 bucket for the flow logs. Required if `flowLogsEnabled` is `true`.
  final pulumi.Input<String?>? flowLogsS3Prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flowLogsEnabled': ?flowLogsEnabled,
      'flowLogsS3Bucket': ?flowLogsS3Bucket,
      'flowLogsS3Prefix': ?flowLogsS3Prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flowLogsEnabled: pulumi.decodeOptionalInput(
        map['flowLogsEnabled'],
        pulumi.decodeBool,
      ),
      flowLogsS3Bucket: pulumi.decodeOptionalInput(
        map['flowLogsS3Bucket'],
        pulumi.decodeString,
      ),
      flowLogsS3Prefix: pulumi.decodeOptionalInput(
        map['flowLogsS3Prefix'],
        pulumi.decodeString,
      ),
    );
  }
}
