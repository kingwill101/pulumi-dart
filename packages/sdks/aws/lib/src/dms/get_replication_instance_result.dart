// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getReplicationInstance.
class const GetReplicationInstanceResult({
  /// The amount of storage (in gigabytes) to be initially allocated for the replication instance.
  final int? allocatedStorage,

  /// Indicates that minor engine upgrades will be applied automatically to the replication instance during the maintenance window.
  final bool? autoMinorVersionUpgrade,

  /// The EC2 Availability Zone that the replication instance will be created in.
  final String? availabilityZone,

  /// The engine version number of the replication instance.
  final String? engineVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN for the KMS key used to encrypt the connection parameters.
  final String? kmsKeyArn,

  /// Specifies if the replication instance is a multi-az deployment.
  final bool? multiAz,

  /// The type of IP address protocol used by the replication instance.
  final String? networkType,

  /// The weekly time range during which system maintenance can occur, in Universal Coordinated Time (UTC).
  final String? preferredMaintenanceWindow,

  /// Specifies the accessibility options for the replication instance. A value of true represents an instance with a public IP address. A value of false represents an instance with a private IP address.
  final bool? publiclyAccessible,
  final String? region,

  /// ARN of the replication instance.
  final String? replicationInstanceArn,

  /// The compute and memory capacity of the replication instance as specified by the replication instance class. See [AWS DMS User Guide](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_ReplicationInstance.Types.html) for information on instance classes.
  final String? replicationInstanceClass,
  final String? replicationInstanceId,

  /// A list of the private IP addresses of the replication instance.
  final List<String>? replicationInstancePrivateIps,

  /// A list of the public IP addresses of the replication instance.
  final List<String>? replicationInstancePublicIps,

  /// A subnet group to associate with the replication instance.
  final String? replicationSubnetGroupId,
  final Map<String, String>? tags,

  /// A set of VPC security group IDs that are used with the replication instance.
  final List<String>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedStorage': ?allocatedStorage,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'availabilityZone': ?availabilityZone,
      'engineVersion': ?engineVersion,
      'id': ?id,
      'kmsKeyArn': ?kmsKeyArn,
      'multiAz': ?multiAz,
      'networkType': ?networkType,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'replicationInstanceArn': ?replicationInstanceArn,
      'replicationInstanceClass': ?replicationInstanceClass,
      'replicationInstanceId': ?replicationInstanceId,
      'replicationInstancePrivateIps': ?replicationInstancePrivateIps,
      'replicationInstancePublicIps': ?replicationInstancePublicIps,
      'replicationSubnetGroupId': ?replicationSubnetGroupId,
      'tags': ?tags,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedStorage: pulumi.decodeOptional(
        map['allocatedStorage'],
        pulumi.decodeInt,
      ),
      autoMinorVersionUpgrade: pulumi.decodeOptional(
        map['autoMinorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyArn: pulumi.decodeOptional(map['kmsKeyArn'], pulumi.decodeString),
      multiAz: pulumi.decodeOptional(map['multiAz'], pulumi.decodeBool),
      networkType: pulumi.decodeOptional(
        map['networkType'],
        pulumi.decodeString,
      ),
      preferredMaintenanceWindow: pulumi.decodeOptional(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      publiclyAccessible: pulumi.decodeOptional(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicationInstanceArn: pulumi.decodeOptional(
        map['replicationInstanceArn'],
        pulumi.decodeString,
      ),
      replicationInstanceClass: pulumi.decodeOptional(
        map['replicationInstanceClass'],
        pulumi.decodeString,
      ),
      replicationInstanceId: pulumi.decodeOptional(
        map['replicationInstanceId'],
        pulumi.decodeString,
      ),
      replicationInstancePrivateIps: pulumi.decodeOptional(
        map['replicationInstancePrivateIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replicationInstancePublicIps: pulumi.decodeOptional(
        map['replicationInstancePublicIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replicationSubnetGroupId: pulumi.decodeOptional(
        map['replicationSubnetGroupId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcSecurityGroupIds: pulumi.decodeOptional(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
