// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AutonomousDatabaseCloneFromDatabase resources.
class const AutonomousDatabaseCloneFromDatabaseState({
  /// The password for the SYS, SYSTEM, and PDB Admin users. The password must be at least 12 characters long, and contain at least 1 uppercase, 1 lowercase, and 1 numeric character. It cannot contain the double quote symbol (`"`) or the username "admin", regardless of casing. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? adminPassword,

  /// Defines the network access type for the Autonomous Database. If the property is explicitly set to an empty list, it allows secure public access to the database from any IP address. If specific ACL (Access Control List) values are provided, access will be restricted to only the specified IP addresses. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<List<String>?>? allowedIpAddresses,

  /// Indicates if auto scaling is enabled for the Autonomous Database CPU core count. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<bool?>? autoScalingEnabled,

  /// Indicates if auto scaling is enabled for the Autonomous Database storage. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<bool?>? autoScalingForStorageEnabled,

  /// Retention period, in days, for backups. Possible values range between `1` and `60`. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<int?>? backupRetentionPeriodInDays,

  /// The character set for the autonomous database. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? characterSet,

  /// The type of clone to create. Possible values are `Full` and `Metadata`. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? cloneType,

  /// The compute amount (CPUs) available to the database. Possible values range between `2.0` and `512.0`. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<double?>? computeCount,

  /// The compute model of the Autonomous Database. Possible values are `ECPU` and `OCPU`. Changing this forces a new Autonomous Database Clone to be created.
  ///
  /// &gt; **Note:** `ECPU` compute model is the recommended model and `OCPU` compute model is legacy.
  final pulumi.Input<String?>? computeModel,

  /// Specifies a list of customer contacts as email addresses. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<List<String>?>? customerContacts,

  /// The maximum storage that can be allocated for the database, in terabytes. Possible values range between `1` and `384`. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<int?>? dataStorageSizeInTb,

  /// A valid Oracle Database version for Autonomous Database. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? databaseVersion,

  /// The Autonomous Database workload type. Possible values are `OLTP` and `DW`, `APEX`, `AJD`. Changing this forces a new Autonomous Database Clone to be created.
  /// * OLTP - indicates an Autonomous Transaction Processing database
  /// * DW - indicates an Autonomous Data Warehouse database
  /// * AJD - indicates an Autonomous JSON Database
  /// * APEX - indicates an Autonomous Database with the Oracle APEX Application Development workload type.
  ///
  /// &gt; **Note:** To clone the database with a different `databaseWorkload` type, please refer to the documentation [here](https://docs.public.oneportal.content.oci.oraclecloud.com/iaas/autonomous-database-serverless/doc/autonomous-clone-cross-workload-type.html#GUID-527A712D-FF82-498B-AB35-8A1623E36EDD) for correct configuration steps.
  final pulumi.Input<String?>? databaseWorkload,

  /// The user-friendly name for the Autonomous Database. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? displayName,

  /// The Oracle license model that applies to the Oracle Autonomous Database. Possible values are `LicenseIncluded` and `BringYourOwnLicense`. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? licenseModel,

  /// The Azure Region where the Autonomous Database should exist. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? location,

  /// Specifies if the Autonomous Database requires mTLS connections. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<bool?>? mtlsConnectionRequired,

  /// The name which should be used for this autonomous database clone from database. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? name,

  /// The national character set for the autonomous database. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? nationalCharacterSet,

  /// The refreshable model for the clone. Possible values are `Automatic` and `Manual`. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? refreshableModel,

  /// The name of the Resource Group where the autonomous database clone from database should exist. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The ID of the source Autonomous Database to clone from. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? sourceAutonomousDatabaseId,

  /// The ID of the subnet the resource is associated with. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? subnetId,

  /// A mapping of tags to assign to the Autonomous Database Clone. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Virtual Network this Autonomous Database Clone should be created in. Changing this forces a new Autonomous Database Clone to be created.
  final pulumi.Input<String?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': ?adminPassword,
      'allowedIpAddresses': ?allowedIpAddresses,
      'autoScalingEnabled': ?autoScalingEnabled,
      'autoScalingForStorageEnabled': ?autoScalingForStorageEnabled,
      'backupRetentionPeriodInDays': ?backupRetentionPeriodInDays,
      'characterSet': ?characterSet,
      'cloneType': ?cloneType,
      'computeCount': ?computeCount,
      'computeModel': ?computeModel,
      'customerContacts': ?customerContacts,
      'dataStorageSizeInTb': ?dataStorageSizeInTb,
      'databaseVersion': ?databaseVersion,
      'databaseWorkload': ?databaseWorkload,
      'displayName': ?displayName,
      'licenseModel': ?licenseModel,
      'location': ?location,
      'mtlsConnectionRequired': ?mtlsConnectionRequired,
      'name': ?name,
      'nationalCharacterSet': ?nationalCharacterSet,
      'refreshableModel': ?refreshableModel,
      'resourceGroupName': ?resourceGroupName,
      'sourceAutonomousDatabaseId': ?sourceAutonomousDatabaseId,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPassword: pulumi.decodeOptionalInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      allowedIpAddresses: pulumi.decodeOptionalInput(
        map['allowedIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoScalingEnabled: pulumi.decodeOptionalInput(
        map['autoScalingEnabled'],
        pulumi.decodeBool,
      ),
      autoScalingForStorageEnabled: pulumi.decodeOptionalInput(
        map['autoScalingForStorageEnabled'],
        pulumi.decodeBool,
      ),
      backupRetentionPeriodInDays: pulumi.decodeOptionalInput(
        map['backupRetentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      characterSet: pulumi.decodeOptionalInput(
        map['characterSet'],
        pulumi.decodeString,
      ),
      cloneType: pulumi.decodeOptionalInput(
        map['cloneType'],
        pulumi.decodeString,
      ),
      computeCount: pulumi.decodeOptionalInput(
        map['computeCount'],
        pulumi.decodeNumber,
      ),
      computeModel: pulumi.decodeOptionalInput(
        map['computeModel'],
        pulumi.decodeString,
      ),
      customerContacts: pulumi.decodeOptionalInput(
        map['customerContacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataStorageSizeInTb: pulumi.decodeOptionalInput(
        map['dataStorageSizeInTb'],
        pulumi.decodeInt,
      ),
      databaseVersion: pulumi.decodeOptionalInput(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      databaseWorkload: pulumi.decodeOptionalInput(
        map['databaseWorkload'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mtlsConnectionRequired: pulumi.decodeOptionalInput(
        map['mtlsConnectionRequired'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nationalCharacterSet: pulumi.decodeOptionalInput(
        map['nationalCharacterSet'],
        pulumi.decodeString,
      ),
      refreshableModel: pulumi.decodeOptionalInput(
        map['refreshableModel'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceAutonomousDatabaseId: pulumi.decodeOptionalInput(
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
