// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rds_cluster_activity_stream_cluster_activity_stream_args_doc}
/// The set of arguments for ClusterActivityStream.
/// {@endtemplate}
/// {@macro pulumi_rds_cluster_activity_stream_cluster_activity_stream_args_doc}
class const ClusterActivityStreamArgs({
  /// Whether the database activity stream includes engine-native audit fields. This option only applies to an Oracle DB instance. By default, no engine-native audit fields are included. Defaults `false`.
  final pulumi.Input<bool?>? engineNativeAuditFieldsIncluded,

  /// AWS KMS key identifier for encrypting messages in the database activity stream. The AWS KMS key identifier is the key ARN, key ID, alias ARN, or alias name for the KMS key.
  required final pulumi.Input<String> kmsKeyId,

  /// Mode of the database activity stream. Database events such as a change or access generate an activity stream event. The database session can handle these events either synchronously or asynchronously. One of: `sync`, `async`.
  required final pulumi.Input<String> mode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the DB cluster.
  required final pulumi.Input<String> resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engineNativeAuditFieldsIncluded': ?engineNativeAuditFieldsIncluded,
      'kmsKeyId': kmsKeyId,
      'mode': mode,
      'region': ?region,
      'resourceArn': resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engineNativeAuditFieldsIncluded: pulumi.decodeOptionalInput(
        map['engineNativeAuditFieldsIncluded'],
        pulumi.decodeBool,
      ),
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
    );
  }
}
