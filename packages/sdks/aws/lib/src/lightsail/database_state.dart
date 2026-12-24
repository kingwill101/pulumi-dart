// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Database resources.
class const DatabaseState({
  /// Whether to apply changes immediately. When false, applies changes during the preferred maintenance window. Some changes may cause an outage.
  final pulumi.Input<bool?>? applyImmediately,

  /// ARN of the database (matches `id`).
  final pulumi.Input<String?>? arn,

  /// Availability Zone in which to create your database. Use the us-east-2a case-sensitive format.
  final pulumi.Input<String?>? availabilityZone,

  /// Whether to enable automated backup retention for your database. When false, disables automated backup retention for your database. Disabling backup retention deletes all automated database backups. Before disabling this, you may want to create a snapshot of your database.
  final pulumi.Input<bool?>? backupRetentionEnabled,

  /// Blueprint ID for your database. A blueprint describes the major engine version of a database. You can get a list of database blueprints IDs by using the AWS CLI command: `aws lightsail get-relational-database-blueprints`
  final pulumi.Input<String?>? blueprintId,

  /// Bundle ID for your database. A bundle describes the performance specifications for your database (see list below). You can get a list of database bundle IDs by using the AWS CLI command: `aws lightsail get-relational-database-bundles`.
  final pulumi.Input<String?>? bundleId,

  /// Certificate associated with the database.
  final pulumi.Input<String?>? caCertificateIdentifier,

  /// Number of vCPUs for the database.
  final pulumi.Input<int?>? cpuCount,

  /// Date and time when the database was created.
  final pulumi.Input<String?>? createdAt,

  /// Size of the disk for the database.
  final pulumi.Input<double?>? diskSize,

  /// Database software (for example, MySQL).
  final pulumi.Input<String?>? engine,

  /// Database engine version (for example, 5.7.23).
  final pulumi.Input<String?>? engineVersion,

  /// Name of the database snapshot created if skip final snapshot is false, which is the default value for that parameter.
  final pulumi.Input<String?>? finalSnapshotName,

  /// Name of the master database created when the Lightsail database resource is created.
  final pulumi.Input<String?>? masterDatabaseName,

  /// Master endpoint FQDN for the database.
  final pulumi.Input<String?>? masterEndpointAddress,

  /// Master endpoint network port for the database.
  final pulumi.Input<int?>? masterEndpointPort,

  /// Password for the master user of your database. The password can include any printable ASCII character except "/", """, or "@".
  final pulumi.Input<String?>? masterPassword,

  /// Master user name for your database.
  final pulumi.Input<String?>? masterUsername,

  /// Daily time range during which automated backups are created for your database if automated backups are enabled. Must be in the hh24:mi-hh24:mi format. Example: `16:00-16:30`. Specified in Coordinated Universal Time (UTC).
  final pulumi.Input<String?>? preferredBackupWindow,

  /// Weekly time range during which system maintenance can occur on your database. Must be in the ddd:hh24:mi-ddd:hh24:mi format. Specified in Coordinated Universal Time (UTC). Example: `Tue:17:00-Tue:17:30`
  final pulumi.Input<String?>? preferredMaintenanceWindow,

  /// Whether the database is accessible to resources outside of your Lightsail account. A value of true specifies a database that is available to resources outside of your Lightsail account. A value of false specifies a database that is available only to your Lightsail resources in the same region as your database.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Amount of RAM in GB for the database.
  final pulumi.Input<double?>? ramSize,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name to use for your Lightsail database resource. Names be unique within each AWS Region in your Lightsail account.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? relationalDatabaseName,

  /// Secondary Availability Zone of a high availability database. The secondary database is used for failover support of a high availability database.
  final pulumi.Input<String?>? secondaryAvailabilityZone,

  /// Whether a final database snapshot is created before your database is deleted. If true is specified, no database snapshot is created. If false is specified, a database snapshot is created before your database is deleted. You must specify the final relational database snapshot name parameter if the skip final snapshot parameter is false.
  final pulumi.Input<bool?>? skipFinalSnapshot,

  /// Support code for the database. Include this code in your email to support when you have questions about a database in Lightsail. This code enables our support team to look up your Lightsail information more easily.
  final pulumi.Input<String?>? supportCode,

  /// Map of tags to assign to the resource. To create a key-only tag, use an empty string as the value. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyImmediately': ?applyImmediately,
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'backupRetentionEnabled': ?backupRetentionEnabled,
      'blueprintId': ?blueprintId,
      'bundleId': ?bundleId,
      'caCertificateIdentifier': ?caCertificateIdentifier,
      'cpuCount': ?cpuCount,
      'createdAt': ?createdAt,
      'diskSize': ?diskSize,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'finalSnapshotName': ?finalSnapshotName,
      'masterDatabaseName': ?masterDatabaseName,
      'masterEndpointAddress': ?masterEndpointAddress,
      'masterEndpointPort': ?masterEndpointPort,
      'masterPassword': ?masterPassword,
      'masterUsername': ?masterUsername,
      'preferredBackupWindow': ?preferredBackupWindow,
      'preferredMaintenanceWindow': ?preferredMaintenanceWindow,
      'publiclyAccessible': ?publiclyAccessible,
      'ramSize': ?ramSize,
      'region': ?region,
      'relationalDatabaseName': ?relationalDatabaseName,
      'secondaryAvailabilityZone': ?secondaryAvailabilityZone,
      'skipFinalSnapshot': ?skipFinalSnapshot,
      'supportCode': ?supportCode,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      backupRetentionEnabled: pulumi.decodeOptionalInput(
        map['backupRetentionEnabled'],
        pulumi.decodeBool,
      ),
      blueprintId: pulumi.decodeOptionalInput(
        map['blueprintId'],
        pulumi.decodeString,
      ),
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
      caCertificateIdentifier: pulumi.decodeOptionalInput(
        map['caCertificateIdentifier'],
        pulumi.decodeString,
      ),
      cpuCount: pulumi.decodeOptionalInput(map['cpuCount'], pulumi.decodeInt),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      diskSize: pulumi.decodeOptionalInput(
        map['diskSize'],
        pulumi.decodeNumber,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      finalSnapshotName: pulumi.decodeOptionalInput(
        map['finalSnapshotName'],
        pulumi.decodeString,
      ),
      masterDatabaseName: pulumi.decodeOptionalInput(
        map['masterDatabaseName'],
        pulumi.decodeString,
      ),
      masterEndpointAddress: pulumi.decodeOptionalInput(
        map['masterEndpointAddress'],
        pulumi.decodeString,
      ),
      masterEndpointPort: pulumi.decodeOptionalInput(
        map['masterEndpointPort'],
        pulumi.decodeInt,
      ),
      masterPassword: pulumi.decodeOptionalInput(
        map['masterPassword'],
        pulumi.decodeString,
      ),
      masterUsername: pulumi.decodeOptionalInput(
        map['masterUsername'],
        pulumi.decodeString,
      ),
      preferredBackupWindow: pulumi.decodeOptionalInput(
        map['preferredBackupWindow'],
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
      ramSize: pulumi.decodeOptionalInput(map['ramSize'], pulumi.decodeNumber),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      relationalDatabaseName: pulumi.decodeOptionalInput(
        map['relationalDatabaseName'],
        pulumi.decodeString,
      ),
      secondaryAvailabilityZone: pulumi.decodeOptionalInput(
        map['secondaryAvailabilityZone'],
        pulumi.decodeString,
      ),
      skipFinalSnapshot: pulumi.decodeOptionalInput(
        map['skipFinalSnapshot'],
        pulumi.decodeBool,
      ),
      supportCode: pulumi.decodeOptionalInput(
        map['supportCode'],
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
    );
  }
}
