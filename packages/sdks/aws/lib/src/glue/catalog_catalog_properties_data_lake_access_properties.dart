// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogCatalogPropertiesDataLakeAccessProperties({
  /// Type of the catalog.
  final pulumi.Input<String?>? catalogType,

  /// Whether data lake access is enabled.
  final pulumi.Input<bool?>? dataLakeAccess,

  /// ARN of the IAM role used for data transfer.
  final pulumi.Input<String?>? dataTransferRole,

  /// ARN of the KMS key used for encryption.
  final pulumi.Input<String?>? kmsKey,

  /// Managed workgroup name.
  final pulumi.Input<String?>? managedWorkgroupName,

  /// Managed workgroup status.
  final pulumi.Input<String?>? managedWorkgroupStatus,

  /// Redshift database name.
  final pulumi.Input<String?>? redshiftDatabaseName,

  /// Status message.
  final pulumi.Input<String?>? statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogType': ?catalogType,
      'dataLakeAccess': ?dataLakeAccess,
      'dataTransferRole': ?dataTransferRole,
      'kmsKey': ?kmsKey,
      'managedWorkgroupName': ?managedWorkgroupName,
      'managedWorkgroupStatus': ?managedWorkgroupStatus,
      'redshiftDatabaseName': ?redshiftDatabaseName,
      'statusMessage': ?statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogType: pulumi.decodeOptionalInput(
        map['catalogType'],
        pulumi.decodeString,
      ),
      dataLakeAccess: pulumi.decodeOptionalInput(
        map['dataLakeAccess'],
        pulumi.decodeBool,
      ),
      dataTransferRole: pulumi.decodeOptionalInput(
        map['dataTransferRole'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      managedWorkgroupName: pulumi.decodeOptionalInput(
        map['managedWorkgroupName'],
        pulumi.decodeString,
      ),
      managedWorkgroupStatus: pulumi.decodeOptionalInput(
        map['managedWorkgroupStatus'],
        pulumi.decodeString,
      ),
      redshiftDatabaseName: pulumi.decodeOptionalInput(
        map['redshiftDatabaseName'],
        pulumi.decodeString,
      ),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
