// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagegateway_tape_pool_tape_pool_args_doc}
/// The set of arguments for TapePool.
/// {@endtemplate}
/// {@macro pulumi_storagegateway_tape_pool_tape_pool_args_doc}
class const TapePoolArgs({
  /// The name of the new custom tape pool.
  required final pulumi.Input<String> poolName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tape retention lock time is set in days. Tape retention lock can be enabled for up to 100 years (36,500 days). Default value is 0.
  final pulumi.Input<int?>? retentionLockTimeInDays,

  /// Tape retention lock can be configured in two modes. When configured in governance mode, AWS accounts with specific IAM permissions are authorized to remove the tape retention lock from archived virtual tapes. When configured in compliance mode, the tape retention lock cannot be removed by any user, including the root AWS account. Possible values are `COMPLIANCE`, `GOVERNANCE`, and `NONE`. Default value is `NONE`.
  final pulumi.Input<String?>? retentionLockType,

  /// The storage class that is associated with the new custom pool. When you use your backup application to eject the tape, the tape is archived directly into the storage class that corresponds to the pool. Possible values are `DEEP_ARCHIVE` or `GLACIER`.
  required final pulumi.Input<String> storageClass,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'poolName': poolName,
      'region': ?region,
      'retentionLockTimeInDays': ?retentionLockTimeInDays,
      'retentionLockType': ?retentionLockType,
      'storageClass': storageClass,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionLockTimeInDays: pulumi.decodeOptionalInput(
        map['retentionLockTimeInDays'],
        pulumi.decodeInt,
      ),
      retentionLockType: pulumi.decodeOptionalInput(
        map['retentionLockType'],
        pulumi.decodeString,
      ),
      storageClass: pulumi.decodeInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
