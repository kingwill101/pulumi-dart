// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_data_catalog_credential.dart';
import 'r2_data_catalog_maintenance_config.dart';

/// Input properties used for looking up and filtering R2DataCatalog resources.
class const R2DataCatalogState({
  /// Use this to identify the account.
  final pulumi.Input<String?>? accountId,

  /// Specifies the associated R2 bucket name.
  final pulumi.Input<String?>? bucket,

  /// Specifies the R2 bucket name.
  final pulumi.Input<String?>? bucketName,

  /// Specifies the Iceberg REST catalog URI that clients use to connect to the catalog.
  final pulumi.Input<String?>? catalogUri,

  /// Contains request to store catalog credentials.
  final pulumi.Input<R2DataCatalogCredential?>? credential,

  /// Shows the credential configuration status.
  /// Available values: "present", "absent".
  final pulumi.Input<String?>? credentialStatus,

  /// Specifies the data-locality jurisdiction of the catalog. The first enable sets it, and it cannot change. Currently always `default`.
  final pulumi.Input<String?>? jurisdiction,

  /// Configures maintenance for the catalog.
  final pulumi.Input<R2DataCatalogMaintenanceConfig?>? maintenanceConfig,

  /// Specifies the catalog name (generated from account and bucket name).
  final pulumi.Input<String?>? name,

  /// Indicates the status of the catalog.
  /// Available values: "active", "inactive".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucket': ?bucket,
      'bucketName': ?bucketName,
      'catalogUri': ?catalogUri,
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            R2DataCatalogCredential,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'credentialStatus': ?credentialStatus,
      'jurisdiction': ?jurisdiction,
      'maintenanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            R2DataCatalogMaintenanceConfig,
            Map<String, dynamic>
          >(maintenanceConfig, (value) => value.toMap()),
      'name': ?name,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      catalogUri: pulumi.decodeOptionalInput(
        map['catalogUri'],
        pulumi.decodeString,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        R2DataCatalogCredential.fromMap,
      ),
      credentialStatus: pulumi.decodeOptionalInput(
        map['credentialStatus'],
        pulumi.decodeString,
      ),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      maintenanceConfig: pulumi.decodeOptionalObjectInput(
        map['maintenanceConfig'],
        R2DataCatalogMaintenanceConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
