// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Snapshot resources.
class const SnapshotState({
  /// All of the Amazon Web Services accounts that have access to restore a snapshot to a provisioned cluster.
  final pulumi.Input<List<String>?>? accountsWithProvisionedRestoreAccesses,

  /// All of the Amazon Web Services accounts that have access to restore a snapshot to a namespace.
  final pulumi.Input<List<String>?>? accountsWithRestoreAccesses,

  /// The username of the database within a snapshot.
  final pulumi.Input<String?>? adminUsername,

  /// ARN of the snapshot.
  final pulumi.Input<String?>? arn,

  /// The unique identifier of the KMS key used to encrypt the snapshot.
  final pulumi.Input<String?>? kmsKeyId,

  /// ARN of the namespace the snapshot was created from.
  final pulumi.Input<String?>? namespaceArn,

  /// The namespace to create a snapshot for.
  final pulumi.Input<String?>? namespaceName,

  /// The owner Amazon Web Services; account of the snapshot.
  final pulumi.Input<String?>? ownerAccount,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// How long to retain the created snapshot. Default value is `-1`.
  final pulumi.Input<int?>? retentionPeriod,

  /// The name of the snapshot.
  final pulumi.Input<String?>? snapshotName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountsWithProvisionedRestoreAccesses':
          ?accountsWithProvisionedRestoreAccesses,
      'accountsWithRestoreAccesses': ?accountsWithRestoreAccesses,
      'adminUsername': ?adminUsername,
      'arn': ?arn,
      'kmsKeyId': ?kmsKeyId,
      'namespaceArn': ?namespaceArn,
      'namespaceName': ?namespaceName,
      'ownerAccount': ?ownerAccount,
      'region': ?region,
      'retentionPeriod': ?retentionPeriod,
      'snapshotName': ?snapshotName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountsWithProvisionedRestoreAccesses: pulumi.decodeOptionalInput(
        map['accountsWithProvisionedRestoreAccesses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      accountsWithRestoreAccesses: pulumi.decodeOptionalInput(
        map['accountsWithRestoreAccesses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      adminUsername: pulumi.decodeOptionalInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      namespaceArn: pulumi.decodeOptionalInput(
        map['namespaceArn'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      ownerAccount: pulumi.decodeOptionalInput(
        map['ownerAccount'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionPeriod: pulumi.decodeOptionalInput(
        map['retentionPeriod'],
        pulumi.decodeInt,
      ),
      snapshotName: pulumi.decodeOptionalInput(
        map['snapshotName'],
        pulumi.decodeString,
      ),
    );
  }
}
