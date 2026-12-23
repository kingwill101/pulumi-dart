// ignore_for_file: unused_element, unnecessary_cast

import 'get_r2_data_catalog_maintenance_config.dart';

/// Result data returned by getR2DataCatalog.
class GetR2DataCatalogResult {
  /// Use this to identify the account.
  final String? accountId;
  /// Specifies the associated R2 bucket name.
  final String? bucket;
  /// Specifies the R2 bucket name.
  final String? bucketName;
  /// Specifies the Iceberg REST catalog URI that clients use to connect to the catalog.
  final String? catalogUri;
  /// Shows the credential configuration status.
  /// Available values: "present", "absent".
  final String? credentialStatus;
  /// Specifies the R2 bucket name.
  final String? id;
  /// Specifies the data-locality jurisdiction of the catalog. The first enable sets it, and it cannot change. Currently always `default`.
  final String? jurisdiction;
  /// Configures maintenance for the catalog.
  final GetR2DataCatalogMaintenanceConfig? maintenanceConfig;
  /// Specifies the catalog name (generated from account and bucket name).
  final String? name;
  /// Indicates the status of the catalog.
  /// Available values: "active", "inactive".
  final String? status;

  /// Creates a new [GetR2DataCatalogResult].
  /// [accountId] Use this to identify the account.
  /// [bucket] Specifies the associated R2 bucket name.
  /// [bucketName] Specifies the R2 bucket name.
  /// [catalogUri] Specifies the Iceberg REST catalog URI that clients use to connect to the catalog.
  /// [credentialStatus] Shows the credential configuration status.
  /// [id] Specifies the R2 bucket name.
  /// [jurisdiction] Specifies the data-locality jurisdiction of the catalog. The first enable sets it, and it cannot change. Currently always `default`.
  /// [maintenanceConfig] Configures maintenance for the catalog.
  /// [name] Specifies the catalog name (generated from account and bucket name).
  /// [status] Indicates the status of the catalog.
  const GetR2DataCatalogResult({
    this.accountId,
    this.bucket,
    this.bucketName,
    this.catalogUri,
    this.credentialStatus,
    this.id,
    this.jurisdiction,
    this.maintenanceConfig,
    this.name,
    this.status,
  });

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

  factory GetR2DataCatalogResult.fromMap(Map<String, dynamic> map) {
    return GetR2DataCatalogResult(
      accountId: (() { final guardedValue = map['accountId']; if (guardedValue == null) return null; return guardedValue as String; })(),
      bucket: (() { final guardedValue = map['bucket']; if (guardedValue == null) return null; return guardedValue as String; })(),
      bucketName: (() { final guardedValue = map['bucketName']; if (guardedValue == null) return null; return guardedValue as String; })(),
      catalogUri: (() { final guardedValue = map['catalogUri']; if (guardedValue == null) return null; return guardedValue as String; })(),
      credentialStatus: (() { final guardedValue = map['credentialStatus']; if (guardedValue == null) return null; return guardedValue as String; })(),
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return guardedValue as String; })(),
      jurisdiction: (() { final guardedValue = map['jurisdiction']; if (guardedValue == null) return null; return guardedValue as String; })(),
      maintenanceConfig: (() { final guardedValue = map['maintenanceConfig']; if (guardedValue == null) return null; return GetR2DataCatalogMaintenanceConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return guardedValue as String; })(),
      status: (() { final guardedValue = map['status']; if (guardedValue == null) return null; return guardedValue as String; })(),
    );
  }
}
