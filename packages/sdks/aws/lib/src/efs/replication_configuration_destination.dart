// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicationConfigurationDestination({
  /// The availability zone in which the replica should be created. If specified, the replica will be created with One Zone storage. If omitted, regional storage will be used.
  final pulumi.Input<String?>? availabilityZoneName,

  /// The ID of the destination file system for the replication. If no ID is provided, then EFS creates a new file system with the default settings.
  final pulumi.Input<String?>? fileSystemId,

  /// The Key ID, ARN, alias, or alias ARN of the KMS key that should be used to encrypt the replica file system. If omitted, the default KMS key for EFS `/aws/elasticfilesystem` will be used.
  final pulumi.Input<String?>? kmsKeyId,

  /// The region in which the replica should be created.
  final pulumi.Input<String?>? region,
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZoneName': ?availabilityZoneName,
      'fileSystemId': ?fileSystemId,
      'kmsKeyId': ?kmsKeyId,
      'region': ?region,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneName: pulumi.decodeOptionalInput(
        map['availabilityZoneName'],
        pulumi.decodeString,
      ),
      fileSystemId: pulumi.decodeOptionalInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
