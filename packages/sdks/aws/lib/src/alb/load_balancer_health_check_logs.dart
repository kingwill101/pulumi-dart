// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerHealthCheckLogs({
  /// S3 bucket name to store the logs in.
  required final pulumi.Input<String> bucket,

  /// Boolean to enable / disable `healthCheckLogs`. Defaults to `false`, even when `bucket` is specified.
  final pulumi.Input<bool?>? enabled,

  /// S3 bucket prefix. Logs are stored in the root if not configured.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'enabled': ?enabled,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
