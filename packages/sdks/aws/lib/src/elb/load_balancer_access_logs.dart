// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerAccessLogs({
  /// The S3 bucket name to store the logs in.
  required final pulumi.Input<String> bucket,

  /// The S3 bucket prefix. Logs are stored in the root if not configured.
  final pulumi.Input<String?>? bucketPrefix,

  /// Boolean to enable / disable `accessLogs`. Default is `true`
  final pulumi.Input<bool?>? enabled,

  /// The publishing interval in minutes. Valid values: `5` and `60`. Default: `60`
  final pulumi.Input<int?>? interval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'bucketPrefix': ?bucketPrefix,
      'enabled': ?enabled,
      'interval': ?interval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      bucketPrefix: pulumi.decodeOptionalInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
    );
  }
}
