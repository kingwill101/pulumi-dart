// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ClusterInstance resources.
class ClusterInstanceState {
  /// Hostname of the instance. See also `endpoint` and `port`.
  final pulumi.Input<String?>? address;
  /// Whether any instance modifications are applied immediately, or during the next maintenance window. Default is `false`.
  final pulumi.Input<bool?>? applyImmediately;
  /// ARN of neptune instance
  final pulumi.Input<String?>? arn;
  /// Whether minor engine upgrades will be applied automatically to the instance during the maintenance window. Default is `true`.
  final pulumi.Input<bool?>? autoMinorVersionUpgrade;
  /// EC2 Availability Zone that the neptune instance is created in.
  final pulumi.Input<String?>? availabilityZone;
  /// Identifier of the `aws.neptune.Cluster` in which to launch this instance.
  final pulumi.Input<String?>? clusterIdentifier;
  /// Region-unique, immutable identifier for the neptune instance.
  final pulumi.Input<String?>? dbiResourceId;
  /// Connection endpoint in `address:port` format.
  final pulumi.Input<String?>? endpoint;
  /// Name of the database engine to be used for the neptune instance. Defaults to `neptune`. Valid Values: `neptune`.
  final pulumi.Input<String?>? engine;
  /// Neptune engine version. Currently configuring this argument has no effect.
  final pulumi.Input<String?>? engineVersion;
  /// Identifier for the neptune instance, if omitted, this provider will assign a random, unique identifier.
  final pulumi.Input<String?>? identifier;
  /// Creates a unique identifier beginning with the specified prefix. Conflicts with `identifier`.
  final pulumi.Input<String?>? identifierPrefix;
  /// Instance class to use.
  final pulumi.Input<String?>? instanceClass;
  /// ARN for the KMS encryption key if one is set to the neptune cluster.
  final pulumi.Input<String?>? kmsKeyArn;
  /// Name of the neptune parameter group to associate with this instance.
  final pulumi.Input<String?>? neptuneParameterGroupName;
  /// Subnet group to associate with this neptune instance. Required if `publiclyAccessible = false`. **NOTE:** This must match the `neptuneSubnetGroupName` of the attached `aws.neptune.Cluster`.
  final pulumi.Input<String?>? neptuneSubnetGroupName;
  /// Port on which the DB accepts connections. Defaults to `8182`.
  final pulumi.Input<int?>? port;
  /// Daily time range during which automated backups are created if automated backups are enabled. Eg: "04:00-09:00"
  final pulumi.Input<String?>? preferredBackupWindow;
  /// Window to perform maintenance in. Syntax: "ddd:hh24:mi-ddd:hh24:mi". Eg: "Mon:00:00-Mon:03:00".
  final pulumi.Input<String?>? preferredMaintenanceWindow;
  /// Default 0. Failover Priority setting on instance level. The reader who has lower tier has higher priority to get promoter to writer.
  final pulumi.Input<int?>? promotionTier;
  /// Bool to control if instance is publicly accessible. Default is `false`.
  final pulumi.Input<bool?>? publiclyAccessible;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Whether a final DB snapshot is created before the DB instance is deleted.
  final pulumi.Input<bool?>? skipFinalSnapshot;
  /// Whether the neptune cluster is encrypted.
  final pulumi.Input<bool?>? storageEncrypted;
  /// Storage type associated with the cluster `standard/iopt1`.
  final pulumi.Input<String?>? storageType;
  /// Map of tags to assign to the instance. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll;
  /// Boolean indicating if this instance is writable. `False` indicates this instance is a read replica.
  final pulumi.Input<bool?>? writer;

  /// Creates a new [ClusterInstanceState].
  /// [address] Hostname of the instance. See also `endpoint` and `port`.
  /// [applyImmediately] Whether any instance modifications are applied immediately, or during the next maintenance window. Default is `false`.
  /// [arn] ARN of neptune instance
  /// [autoMinorVersionUpgrade] Whether minor engine upgrades will be applied automatically to the instance during the maintenance window. Default is `true`.
  /// [availabilityZone] EC2 Availability Zone that the neptune instance is created in.
  /// [clusterIdentifier] Identifier of the `aws.neptune.Cluster` in which to launch this instance.
  /// [dbiResourceId] Region-unique, immutable identifier for the neptune instance.
  /// [endpoint] Connection endpoint in `address:port` format.
  /// [engine] Name of the database engine to be used for the neptune instance. Defaults to `neptune`. Valid Values: `neptune`.
  /// [engineVersion] Neptune engine version. Currently configuring this argument has no effect.
  /// [identifier] Identifier for the neptune instance, if omitted, this provider will assign a random, unique identifier.
  /// [identifierPrefix] Creates a unique identifier beginning with the specified prefix. Conflicts with `identifier`.
  /// [instanceClass] Instance class to use.
  /// [kmsKeyArn] ARN for the KMS encryption key if one is set to the neptune cluster.
  /// [neptuneParameterGroupName] Name of the neptune parameter group to associate with this instance.
  /// [neptuneSubnetGroupName] Subnet group to associate with this neptune instance. Required if `publiclyAccessible = false`. **NOTE:** This must match the `neptuneSubnetGroupName` of the attached `aws.neptune.Cluster`.
  /// [port] Port on which the DB accepts connections. Defaults to `8182`.
  /// [preferredBackupWindow] Daily time range during which automated backups are created if automated backups are enabled. Eg: "04:00-09:00"
  /// [preferredMaintenanceWindow] Window to perform maintenance in. Syntax: "ddd:hh24:mi-ddd:hh24:mi". Eg: "Mon:00:00-Mon:03:00".
  /// [promotionTier] Default 0. Failover Priority setting on instance level. The reader who has lower tier has higher priority to get promoter to writer.
  /// [publiclyAccessible] Bool to control if instance is publicly accessible. Default is `false`.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [skipFinalSnapshot] Whether a final DB snapshot is created before the DB instance is deleted.
  /// [storageEncrypted] Whether the neptune cluster is encrypted.
  /// [storageType] Storage type associated with the cluster `standard/iopt1`.
  /// [tags] Map of tags to assign to the instance. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [tagsAll] Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  /// [writer] Boolean indicating if this instance is writable. `False` indicates this instance is a read replica.
  const ClusterInstanceState({
    this.address,
    this.applyImmediately,
    this.arn,
    this.autoMinorVersionUpgrade,
    this.availabilityZone,
    this.clusterIdentifier,
    this.dbiResourceId,
    this.endpoint,
    this.engine,
    this.engineVersion,
    this.identifier,
    this.identifierPrefix,
    this.instanceClass,
    this.kmsKeyArn,
    this.neptuneParameterGroupName,
    this.neptuneSubnetGroupName,
    this.port,
    this.preferredBackupWindow,
    this.preferredMaintenanceWindow,
    this.promotionTier,
    this.publiclyAccessible,
    this.region,
    this.skipFinalSnapshot,
    this.storageEncrypted,
    this.storageType,
    this.tags,
    this.tagsAll,
    this.writer,
  });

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

  factory ClusterInstanceState.fromMap(Map<String, dynamic> map) {
    return ClusterInstanceState(
      address: (() { final guardedValue = map['address']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      applyImmediately: (() { final guardedValue = map['applyImmediately']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      autoMinorVersionUpgrade: (() { final guardedValue = map['autoMinorVersionUpgrade']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      availabilityZone: (() { final guardedValue = map['availabilityZone']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      clusterIdentifier: (() { final guardedValue = map['clusterIdentifier']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      dbiResourceId: (() { final guardedValue = map['dbiResourceId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      endpoint: (() { final guardedValue = map['endpoint']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      engine: (() { final guardedValue = map['engine']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      engineVersion: (() { final guardedValue = map['engineVersion']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      identifier: (() { final guardedValue = map['identifier']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      identifierPrefix: (() { final guardedValue = map['identifierPrefix']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      instanceClass: (() { final guardedValue = map['instanceClass']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      kmsKeyArn: (() { final guardedValue = map['kmsKeyArn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      neptuneParameterGroupName: (() { final guardedValue = map['neptuneParameterGroupName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      neptuneSubnetGroupName: (() { final guardedValue = map['neptuneSubnetGroupName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      port: (() { final guardedValue = map['port']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      preferredBackupWindow: (() { final guardedValue = map['preferredBackupWindow']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      preferredMaintenanceWindow: (() { final guardedValue = map['preferredMaintenanceWindow']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      promotionTier: (() { final guardedValue = map['promotionTier']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      publiclyAccessible: (() { final guardedValue = map['publiclyAccessible']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      skipFinalSnapshot: (() { final guardedValue = map['skipFinalSnapshot']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      storageEncrypted: (() { final guardedValue = map['storageEncrypted']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      storageType: (() { final guardedValue = map['storageType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      tagsAll: (() { final guardedValue = map['tagsAll']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      writer: (() { final guardedValue = map['writer']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
    );
  }
}
