// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCatalogCatalogPropertyDataLakeAccessProperty({
  /// Type of the catalog.
  required final pulumi.Input<String> catalogType,

  /// Whether data lake access is enabled.
  required final pulumi.Input<bool> dataLakeAccess,

  /// ARN of the IAM role used for data transfer.
  required final pulumi.Input<String> dataTransferRole,

  /// ARN of the KMS key used for encryption.
  required final pulumi.Input<String> kmsKey,

  /// Managed workgroup name.
  required final pulumi.Input<String> managedWorkgroupName,

  /// Managed workgroup status.
  required final pulumi.Input<String> managedWorkgroupStatus,

  /// Redshift database name.
  required final pulumi.Input<String> redshiftDatabaseName,

  /// Status message.
  required final pulumi.Input<String> statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogType': catalogType,
      'dataLakeAccess': dataLakeAccess,
      'dataTransferRole': dataTransferRole,
      'kmsKey': kmsKey,
      'managedWorkgroupName': managedWorkgroupName,
      'managedWorkgroupStatus': managedWorkgroupStatus,
      'redshiftDatabaseName': redshiftDatabaseName,
      'statusMessage': statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogType: pulumi.decodeInput(map['catalogType'], pulumi.decodeString),
      dataLakeAccess: pulumi.decodeInput(
        map['dataLakeAccess'],
        pulumi.decodeBool,
      ),
      dataTransferRole: pulumi.decodeInput(
        map['dataTransferRole'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeInput(map['kmsKey'], pulumi.decodeString),
      managedWorkgroupName: pulumi.decodeInput(
        map['managedWorkgroupName'],
        pulumi.decodeString,
      ),
      managedWorkgroupStatus: pulumi.decodeInput(
        map['managedWorkgroupStatus'],
        pulumi.decodeString,
      ),
      redshiftDatabaseName: pulumi.decodeInput(
        map['redshiftDatabaseName'],
        pulumi.decodeString,
      ),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
