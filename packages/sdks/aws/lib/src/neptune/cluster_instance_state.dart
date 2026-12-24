// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ClusterInstance resources.
class const ClusterInstanceState({
  /// Hostname of the instance. See also `endpoint` and `port`.
  final pulumi.Input<String?>? address,

  /// Whether any instance modifications are applied immediately, or during the next maintenance window. Default is `false`.
  final pulumi.Input<bool?>? applyImmediately,

  /// ARN of neptune instance
  final pulumi.Input<String?>? arn,

  /// Whether minor engine upgrades will be applied automatically to the instance during the maintenance window. Default is `true`.
  final pulumi.Input<bool?>? autoMinorVersionUpgrade,

  /// EC2 Availability Zone that the neptune instance is created in.
  final pulumi.Input<String?>? availabilityZone,

  /// Identifier of the `aws.neptune.Cluster` in which to launch this instance.
  final pulumi.Input<String?>? clusterIdentifier,

  /// Region-unique, immutable identifier for the neptune instance.
  final pulumi.Input<String?>? dbiResourceId,

  /// Connection endpoint in `address:port` format.
  final pulumi.Input<String?>? endpoint,

  /// Name of the database engine to be used for the neptune instance. Defaults to `neptune`. Valid Values: `neptune`.
  final pulumi.Input<String?>? engine,

  /// Neptune engine version. Currently configuring this argument has no effect.
  final pulumi.Input<String?>? engineVersion,

  /// Identifier for the neptune instance, if omitted, this provider will assign a random, unique identifier.
  final pulumi.Input<String?>? identifier,

  /// Creates a unique identifier beginning with the specified prefix. Conflicts with `identifier`.
  final pulumi.Input<String?>? identifierPrefix,

  /// Instance class to use.
  final pulumi.Input<String?>? instanceClass,

  /// ARN for the KMS encryption key if one is set to the neptune cluster.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Name of the neptune parameter group to associate with this instance.
  final pulumi.Input<String?>? neptuneParameterGroupName,

  /// Subnet group to associate with this neptune instance. Required if `publiclyAccessible = false`. **NOTE:** This must match the `neptuneSubnetGroupName` of the attached `aws.neptune.Cluster`.
  final pulumi.Input<String?>? neptuneSubnetGroupName,

  /// Port on which the DB accepts connections. Defaults to `8182`.
  final pulumi.Input<int?>? port,

  /// Daily time range during which automated backups are created if automated backups are enabled. Eg: "04:00-09:00"
  final pulumi.Input<String?>? preferredBackupWindow,

  /// Window to perform maintenance in. Syntax: "ddd:hh24:mi-ddd:hh24:mi". Eg: "Mon:00:00-Mon:03:00".
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// Default 0. Failover Priority setting on instance level. The reader who has lower tier has higher priority to get promoter to writer.
  final pulumi.Input<int?>? promotionTier,

  /// Bool to control if instance is publicly accessible. Default is `false`.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether a final DB snapshot is created before the DB instance is deleted.
  final pulumi.Input<bool?>? skipFinalSnapshot,

  /// Whether the neptune cluster is encrypted.
  final pulumi.Input<bool?>? storageEncrypted,

  /// Storage type associated with the cluster `standard/iopt1`.
  final pulumi.Input<String?>? storageType,

  /// Map of tags to assign to the instance. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Boolean indicating if this instance is writable. `False` indicates this instance is a read replica.
  final pulumi.Input<bool?>? writer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'applyImmediately': ?applyImmediately,
      'arn': ?arn,
      'autoMinorVersionUpgrade': ?autoMinorVersionUpgrade,
      'availabilityZone': ?availabilityZone,
      'clusterIdentifier': ?clusterIdentifier,
      'dbiResourceId': ?dbiResourceId,
      'endpoint': ?endpoint,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'identifier': ?identifier,
      'identifierPrefix': ?identifierPrefix,
      'instanceClass': ?instanceClass,
      'kmsKeyArn': ?kmsKeyArn,
      'neptuneParameterGroupName': ?neptuneParameterGroupName,
      'neptuneSubnetGroupName': ?neptuneSubnetGroupName,
      'port': ?port,
      'preferredBackupWindow': ?preferredBackupWindow,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'promotionTier': ?promotionTier,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'skipFinalSnapshot': ?skipFinalSnapshot,
      'storageEncrypted': ?storageEncrypted,
      'storageType': ?storageType,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'writer': ?writer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoMinorVersionUpgrade: pulumi.decodeOptionalInput(
        map['autoMinorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      clusterIdentifier: pulumi.decodeOptionalInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      dbiResourceId: pulumi.decodeOptionalInput(
        map['dbiResourceId'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      identifierPrefix: pulumi.decodeOptionalInput(
        map['identifierPrefix'],
        pulumi.decodeString,
      ),
      instanceClass: pulumi.decodeOptionalInput(
        map['instanceClass'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      neptuneParameterGroupName: pulumi.decodeOptionalInput(
        map['neptuneParameterGroupName'],
        pulumi.decodeString,
      ),
      neptuneSubnetGroupName: pulumi.decodeOptionalInput(
        map['neptuneSubnetGroupName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      preferredBackupWindow: pulumi.decodeOptionalInput(
        map['preferredBackupWindow'],
        pulumi.decodeString,
      ),
      preferredMaintenanceWindow: pulumi.decodeOptionalInput(
        map['preferredMaintenanceWindow'],
        pulumi.decodeString,
      ),
      promotionTier: pulumi.decodeOptionalInput(
        map['promotionTier'],
        pulumi.decodeInt,
      ),
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipFinalSnapshot: pulumi.decodeOptionalInput(
        map['skipFinalSnapshot'],
        pulumi.decodeBool,
      ),
      storageEncrypted: pulumi.decodeOptionalInput(
        map['storageEncrypted'],
        pulumi.decodeBool,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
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
      writer: pulumi.decodeOptionalInput(map['writer'], pulumi.decodeBool),
    );
  }
}
