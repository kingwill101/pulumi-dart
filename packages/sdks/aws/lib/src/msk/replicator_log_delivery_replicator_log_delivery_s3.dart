// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicatorLogDeliveryReplicatorLogDeliveryS3({
  /// Name of the S3 bucket. Required if `enabled` is `true`. If `enabled` is `false`, this value must not be set.
  final pulumi.Input<String?>? bucket,

  /// Boolean whether to enable log delivery to S3.
  required final pulumi.Input<bool> enabled,

  /// Prefix to use when storing replicator logs in S3. If `enabled` is `false`, this value must not be set.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'enabled': enabled,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
