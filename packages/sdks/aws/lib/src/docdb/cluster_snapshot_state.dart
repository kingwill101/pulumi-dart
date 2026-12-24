// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ClusterSnapshot resources.
class const ClusterSnapshotState({
  /// List of EC2 Availability Zones that instances in the DocumentDB cluster snapshot can be restored in.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// The DocumentDB Cluster Identifier from which to take the snapshot.
  final pulumi.Input<String?>? dbClusterIdentifier,

  /// ARN for the DocumentDB Cluster Snapshot.
  final pulumi.Input<String?>? dbClusterSnapshotArn,

  /// The Identifier for the snapshot.
  final pulumi.Input<String?>? dbClusterSnapshotIdentifier,

  /// Specifies the name of the database engine.
  final pulumi.Input<String?>? engine,

  /// Version of the database engine for this DocumentDB cluster snapshot.
  final pulumi.Input<String?>? engineVersion,

  /// If storageEncrypted is true, the AWS KMS key identifier for the encrypted DocumentDB cluster snapshot.
  final pulumi.Input<String?>? kmsKeyId,

  /// Port that the DocumentDB cluster was listening on at the time of the snapshot.
  final pulumi.Input<int?>? port,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<String?>? snapshotType,
  final pulumi.Input<String?>? sourceDbClusterSnapshotArn,

  /// The status of this DocumentDB Cluster Snapshot.
  final pulumi.Input<String?>? status,

  /// Specifies whether the DocumentDB cluster snapshot is encrypted.
  final pulumi.Input<bool?>? storageEncrypted,

  /// The VPC ID associated with the DocumentDB cluster snapshot.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': ?availabilityZones,
      'dbClusterIdentifier': ?dbClusterIdentifier,
      'dbClusterSnapshotArn': ?dbClusterSnapshotArn,
      'dbClusterSnapshotIdentifier': ?dbClusterSnapshotIdentifier,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'kmsKeyId': ?kmsKeyId,
      'port': ?port,
      'region': ?region,
      'snapshotType': ?snapshotType,
      'sourceDbClusterSnapshotArn': ?sourceDbClusterSnapshotArn,
      'status': ?status,
      'storageEncrypted': ?storageEncrypted,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dbClusterIdentifier: pulumi.decodeOptionalInput(
        map['dbClusterIdentifier'],
        pulumi.decodeString,
      ),
      dbClusterSnapshotArn: pulumi.decodeOptionalInput(
        map['dbClusterSnapshotArn'],
        pulumi.decodeString,
      ),
      dbClusterSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['dbClusterSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotType: pulumi.decodeOptionalInput(
        map['snapshotType'],
        pulumi.decodeString,
      ),
      sourceDbClusterSnapshotArn: pulumi.decodeOptionalInput(
        map['sourceDbClusterSnapshotArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      storageEncrypted: pulumi.decodeOptionalInput(
        map['storageEncrypted'],
        pulumi.decodeBool,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
