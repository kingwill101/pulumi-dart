// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_r2_data_catalog_maintenance_config.dart';

/// Result data returned by getR2DataCatalog.
class const GetR2DataCatalogResult({
  /// Use this to identify the account.
  final String? accountId,

  /// Specifies the associated R2 bucket name.
  final String? bucket,

  /// Specifies the R2 bucket name.
  final String? bucketName,

  /// Specifies the Iceberg REST catalog URI that clients use to connect to the catalog.
  final String? catalogUri,

  /// Shows the credential configuration status.
  /// Available values: "present", "absent".
  final String? credentialStatus,

  /// Specifies the R2 bucket name.
  final String? id,

  /// Specifies the data-locality jurisdiction of the catalog. The first enable sets it, and it cannot change. Currently always `default`.
  final String? jurisdiction,

  /// Configures maintenance for the catalog.
  final GetR2DataCatalogMaintenanceConfig? maintenanceConfig,

  /// Specifies the catalog name (generated from account and bucket name).
  final String? name,

  /// Indicates the status of the catalog.
  /// Available values: "active", "inactive".
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucket': ?bucket,
      'bucketName': ?bucketName,
      'catalogUri': ?catalogUri,
      'credentialStatus': ?credentialStatus,
      'id': ?id,
      'jurisdiction': ?jurisdiction,
      'maintenanceConfig': ?maintenanceConfig?.toMap(),
      'name': ?name,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      bucketName: pulumi.decodeOptional(map['bucketName'], pulumi.decodeString),
      catalogUri: pulumi.decodeOptional(map['catalogUri'], pulumi.decodeString),
      credentialStatus: pulumi.decodeOptional(
        map['credentialStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jurisdiction: pulumi.decodeOptional(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      maintenanceConfig: pulumi.decodeNullableObject(
        map['maintenanceConfig'],
        GetR2DataCatalogMaintenanceConfig.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
