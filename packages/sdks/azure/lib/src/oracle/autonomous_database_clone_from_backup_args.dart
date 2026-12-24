// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracle_autonomous_database_clone_from_backup_autonomous_database_clone_from_backup_args_doc}
/// The set of arguments for AutonomousDatabaseCloneFromBackup.
/// {@endtemplate}
/// {@macro pulumi_oracle_autonomous_database_clone_from_backup_autonomous_database_clone_from_backup_args_doc}
class const AutonomousDatabaseCloneFromBackupArgs({
  /// The password for the SYS, SYSTEM, and PDB Admin users. The password must be at least 12 characters long, and contain at least 1 uppercase, 1 lowercase, and 1 numeric character. It cannot contain the double quote symbol (") or the username "admin," regardless of casing. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<String> adminPassword,

  /// Defines the network access type for the Autonomous Database. If the property is explicitly set to an empty list, it allows secure public access to the database from any IP address. If specific ACL (Access Control List) values are provided, access will be restricted to only the specified IP addresses. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<List<String>?>? allowedIpAddresses,

  /// Indicates if auto-scaling is enabled for the Autonomous Database CPU core count. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<bool> autoScalingEnabled,

  /// Indicates if auto-scaling is enabled for the Autonomous Database storage. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<bool> autoScalingForStorageEnabled,

  /// Retention period, in days, for backups. Possible values range between `1` and `60`. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<int> backupRetentionPeriodInDays,

  /// The autonomous database backup time stamp to be used for a cloning autonomous database. Changing this forces a new Autonomous Database Clone to be created.
  ///
  /// &gt; **Note:** If `backupTimestamp` is not provided latest backup timestamp will be used.
  final pulumi.Input<String?>? backupTimestamp,

  /// The character set for the autonomous database. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<String> characterSet,

  /// The type of clone to create. Possible values are Full and Metadata. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<String> cloneType,

  /// The compute amount (CPUs) available to the database. Possible values range between `2.0` and `512.0`. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<double> computeCount,

  /// The compute model of the Autonomous Database. Possible values are `ECPU` and `OCPU`. Changing this forces a new Autonomous Database Clone to be created.
  ///
  /// &gt; **Note:** `ECPU` compute model is the recommended model and `OCPU` compute model is legacy.
  required final pulumi.Input<String> computeModel,

  /// Specifies a list of customer contact email addresses. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<List<String>?>? customerContacts,

  /// The maximum storage that can be allocated for the database, in terabytes. Possible values range between `1` and `384`. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<int> dataStorageSizeInTb,

  /// A valid Oracle Database version for Autonomous Database. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<String> databaseVersion,

  /// The Autonomous Database workload type. Possible values are `OLTP`, `DW`, `APEX`, and `AJD`. Changing this forces a new Autonomous Database Clone to be created.
  ///
  /// * OLTP: Indicates an Autonomous Transaction Processing database.
  /// * DW: Indicates an Autonomous Data Warehouse database.
  /// * AJD: Indicates an Autonomous JSON Database.
  /// * APEX: Indicates an Autonomous Database with the Oracle APEX Application Development workload type.
  required final pulumi.Input<String> databaseWorkload,

  /// The user-friendly name for the Autonomous Database. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<String> displayName,

  /// The Oracle license model that applies to the Oracle Autonomous Database. Possible values are `LicenseIncluded` and `BringYourOwnLicense`. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<String> licenseModel,

  /// The Azure Region where the autonomous database clone from backup should exist. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? location,

  /// Specifies if the Autonomous Database requires mTLS connections. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<bool> mtlsConnectionRequired,

  /// The name which should be used for this autonomous database clone from backup. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? name,

  /// The national character set for the autonomous database. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<String> nationalCharacterSet,

  /// The name of the Resource Group where the autonomous database clone from backup should exist. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the source Autonomous Database to clone from. Changing this forces a new Autonomous Database Clone to be created.
  required final pulumi.Input<String> sourceAutonomousDatabaseId,

  /// The ID of the subnet the resource is associated with. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? subnetId,

  /// A mapping of tags which should be assigned to the autonomous database clone from backup. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Virtual Network this Autonomous Database Clone should be created in. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': adminPassword,
      'allowedIpAddresses': ?allowedIpAddresses,
      'autoScalingEnabled': autoScalingEnabled,
      'autoScalingForStorageEnabled': autoScalingForStorageEnabled,
      'backupRetentionPeriodInDays': backupRetentionPeriodInDays,
      'backupTimestamp': ?backupTimestamp,
      'characterSet': characterSet,
      'cloneType': cloneType,
      'computeCount': computeCount,
      'computeModel': computeModel,
      'customerContacts': ?customerContacts,
      'dataStorageSizeInTb': dataStorageSizeInTb,
      'databaseVersion': databaseVersion,
      'databaseWorkload': databaseWorkload,
      'displayName': displayName,
      'licenseModel': licenseModel,
      'location': ?location,
      'mtlsConnectionRequired': mtlsConnectionRequired,
      'name': ?name,
      'nationalCharacterSet': nationalCharacterSet,
      'resourceGroupName': resourceGroupName,
      'sourceAutonomousDatabaseId': sourceAutonomousDatabaseId,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPassword: pulumi.decodeInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      allowedIpAddresses: pulumi.decodeOptionalInput(
        map['allowedIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoScalingEnabled: pulumi.decodeInput(
        map['autoScalingEnabled'],
        pulumi.decodeBool,
      ),
      autoScalingForStorageEnabled: pulumi.decodeInput(
        map['autoScalingForStorageEnabled'],
        pulumi.decodeBool,
      ),
      backupRetentionPeriodInDays: pulumi.decodeInput(
        map['backupRetentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      backupTimestamp: pulumi.decodeOptionalInput(
        map['backupTimestamp'],
        pulumi.decodeString,
      ),
      characterSet: pulumi.decodeInput(
        map['characterSet'],
        pulumi.decodeString,
      ),
      cloneType: pulumi.decodeInput(map['cloneType'], pulumi.decodeString),
      computeCount: pulumi.decodeInput(
        map['computeCount'],
        pulumi.decodeNumber,
      ),
      computeModel: pulumi.decodeInput(
        map['computeModel'],
        pulumi.decodeString,
      ),
      customerContacts: pulumi.decodeOptionalInput(
        map['customerContacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataStorageSizeInTb: pulumi.decodeInput(
        map['dataStorageSizeInTb'],
        pulumi.decodeInt,
      ),
      databaseVersion: pulumi.decodeInput(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      databaseWorkload: pulumi.decodeInput(
        map['databaseWorkload'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      licenseModel: pulumi.decodeInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mtlsConnectionRequired: pulumi.decodeInput(
        map['mtlsConnectionRequired'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nationalCharacterSet: pulumi.decodeInput(
        map['nationalCharacterSet'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceAutonomousDatabaseId: pulumi.decodeInput(
        map['sourceAutonomousDatabaseId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
