// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_instance_kerberos_authentication_settings.dart';

/// Input properties used for looking up and filtering ReplicationInstance resources.
class const ReplicationInstanceState({
  /// The amount of storage (in gigabytes) to be initially allocated for the replication instance.
  final pulumi.Input<int?>? allocatedStorage,

  /// Indicates that major version upgrades are allowed.
  final pulumi.Input<bool?>? allowMajorVersionUpgrade,

  /// Indicates whether the changes should be applied immediately or during the next maintenance window. Only used when updating an existing resource.
  final pulumi.Input<bool?>? applyImmediately,

  /// Indicates that minor engine upgrades will be applied automatically to the replication instance during the maintenance window.
  final pulumi.Input<bool?>? autoMinorVersionUpgrade,

  /// The EC2 Availability Zone that the replication instance will be created in.
  final pulumi.Input<String?>? availabilityZone,

  /// A list of custom DNS name servers supported for the replication instance to access your on-premise source or target database. This list overrides the default name servers supported by the replication instance. You can specify a comma-separated list of internet addresses for up to four on-premise DNS name servers.
  final pulumi.Input<String?>? dnsNameServers,

  /// The engine version number of the replication instance.
  final pulumi.Input<String?>? engineVersion,

  /// Configuration block for settings required for Kerberos authentication. See below.
  final pulumi.Input<ReplicationInstanceKerberosAuthenticationSettings?>?
  kerberosAuthenticationSettings,

  /// ARN for the KMS key that will be used to encrypt the connection parameters. If you do not specify a value for `kmsKeyArn`, then AWS DMS will use your default encryption key. AWS KMS creates the default encryption key for your AWS account. Your AWS account has a different default encryption key for each AWS region.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Specifies if the replication instance is a multi-az deployment. You cannot set the `availabilityZone` parameter if the `multiAz` parameter is set to `true`.
  final pulumi.Input<bool?>? multiAz,

  /// The type of IP address protocol used by a replication instance. Valid values: `IPV4`, `DUAL`.
  final pulumi.Input<String?>? networkType,

  /// The weekly time range during which system maintenance can occur, in Universal Coordinated Time (UTC).
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// Specifies the accessibility options for the replication instance. A value of true represents an instance with a public IP address. A value of false represents an instance with a private IP address.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the replication instance.
  final pulumi.Input<String?>? replicationInstanceArn,

  /// The compute and memory capacity of the replication instance as specified by the replication instance class. See [AWS DMS User Guide](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_ReplicationInstance.Types.html) for available instance sizes and advice on which one to choose.
  final pulumi.Input<String?>? replicationInstanceClass,

  /// The replication instance identifier. This parameter is stored as a lowercase string.
  final pulumi.Input<String?>? replicationInstanceId,

  /// A list of the private IP addresses of the replication instance.
  final pulumi.Input<List<String>?>? replicationInstancePrivateIps,

  /// A list of the public IP addresses of the replication instance.
  final pulumi.Input<List<String>?>? replicationInstancePublicIps,

  /// A subnet group to associate with the replication instance.
  final pulumi.Input<String?>? replicationSubnetGroupId,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// A list of VPC security group IDs to be used with the replication instance. The VPC security groups must work with the VPC containing the replication instance.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedStorage': ?allocatedStorage,
      'allowMajorVersionUpgrade': ?allowMajorVersionUpgrade,
      'applyImmediately': ?applyImmediately,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'availabilityZone': ?availabilityZone,
      'dnsNameServers': ?dnsNameServers,
      'engineVersion': ?engineVersion,
      'kerberosAuthenticationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicationInstanceKerberosAuthenticationSettings,
            Map<String, dynamic>
          >(kerberosAuthenticationSettings, (value) => value.toMap()),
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
      'tagsAll': ?tagsAll,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedStorage: pulumi.decodeOptionalInput(
        map['allocatedStorage'],
        pulumi.decodeInt,
      ),
      allowMajorVersionUpgrade: pulumi.decodeOptionalInput(
        map['allowMajorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
      autoMinorVersionUpgrade: pulumi.decodeOptionalInput(
        map['autoMinorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      dnsNameServers: pulumi.decodeOptionalInput(
        map['dnsNameServers'],
        pulumi.decodeString,
      ),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      kerberosAuthenticationSettings: pulumi.decodeOptionalObjectInput(
        map['kerberosAuthenticationSettings'],
        ReplicationInstanceKerberosAuthenticationSettings.fromMap,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      multiAz: pulumi.decodeOptionalInput(map['multiAz'], pulumi.decodeBool),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      preferredMaintenanceWindow: pulumi.decodeOptionalInput(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationInstanceArn: pulumi.decodeOptionalInput(
        map['replicationInstanceArn'],
        pulumi.decodeString,
      ),
      replicationInstanceClass: pulumi.decodeOptionalInput(
        map['replicationInstanceClass'],
        pulumi.decodeString,
      ),
      replicationInstanceId: pulumi.decodeOptionalInput(
        map['replicationInstanceId'],
        pulumi.decodeString,
      ),
      replicationInstancePrivateIps: pulumi.decodeOptionalInput(
        map['replicationInstancePrivateIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replicationInstancePublicIps: pulumi.decodeOptionalInput(
        map['replicationInstancePublicIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replicationSubnetGroupId: pulumi.decodeOptionalInput(
        map['replicationSubnetGroupId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
