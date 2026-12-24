// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iceberg_catalog_federated_catalog_options_glue_catalog_info.dart';
import 'iceberg_catalog_federated_catalog_options_refresh_options.dart';
import 'iceberg_catalog_federated_catalog_options_refresh_status.dart';
import 'iceberg_catalog_federated_catalog_options_unity_catalog_info.dart';

class const IcebergCatalogFederatedCatalogOptions({
  /// Configuration for an AWS Glue remote catalog. Exactly one of
  /// unityCatalogInfo or glueCatalogInfo must be specified.
  /// Structure is documented below.
  final pulumi.Input<IcebergCatalogFederatedCatalogOptionsGlueCatalogInfo?>?
  glueCatalogInfo,

  /// Configuration for metadata synchronization from the remote catalog.
  /// Structure is documented below.
  final pulumi.Input<IcebergCatalogFederatedCatalogOptionsRefreshOptions?>?
  refreshOptions,

  /// (Output)
  /// Output only. The status of the most recent metadata refresh.
  /// Structure is documented below.
  final pulumi.Input<List<IcebergCatalogFederatedCatalogOptionsRefreshStatus>?>?
  refreshStatuses,

  /// The secret resource name in Secret Manager, in the format
  /// `projects/{projectId}/locations/{location}/secrets/{secret_id}`.
  /// Used to store credentials for authenticating with the remote catalog.
  final pulumi.Input<String?>? secretName,

  /// The Service Directory service name for private network connectivity
  /// through Cross-Cloud Interconnect.
  final pulumi.Input<String?>? serviceDirectoryName,

  /// Configuration for a Databricks Unity Catalog remote catalog. Exactly
  /// one of unityCatalogInfo or glueCatalogInfo must be specified.
  /// Structure is documented below.
  final pulumi.Input<IcebergCatalogFederatedCatalogOptionsUnityCatalogInfo?>?
  unityCatalogInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'glueCatalogInfo':
          ?pulumi.Input.mapOptionalInputValue<
            IcebergCatalogFederatedCatalogOptionsGlueCatalogInfo,
            Map<String, dynamic>
          >(glueCatalogInfo, (value) => value.toMap()),
      'refreshOptions':
          ?pulumi.Input.mapOptionalInputValue<
            IcebergCatalogFederatedCatalogOptionsRefreshOptions,
            Map<String, dynamic>
          >(refreshOptions, (value) => value.toMap()),
      'refreshStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<IcebergCatalogFederatedCatalogOptionsRefreshStatus>,
            List<Map<String, dynamic>>
          >(
            refreshStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  IcebergCatalogFederatedCatalogOptionsRefreshStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretName': ?secretName,
      'serviceDirectoryName': ?serviceDirectoryName,
      'unityCatalogInfo':
          ?pulumi.Input.mapOptionalInputValue<
            IcebergCatalogFederatedCatalogOptionsUnityCatalogInfo,
            Map<String, dynamic>
          >(unityCatalogInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      glueCatalogInfo: pulumi.decodeOptionalObjectInput(
        map['glueCatalogInfo'],
        IcebergCatalogFederatedCatalogOptionsGlueCatalogInfo.fromMap,
      ),
      refreshOptions: pulumi.decodeOptionalObjectInput(
        map['refreshOptions'],
        IcebergCatalogFederatedCatalogOptionsRefreshOptions.fromMap,
      ),
      refreshStatuses: pulumi.decodeOptionalInput(
        map['refreshStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          IcebergCatalogFederatedCatalogOptionsRefreshStatus.fromMap,
        ),
      ),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
      serviceDirectoryName: pulumi.decodeOptionalInput(
        map['serviceDirectoryName'],
        pulumi.decodeString,
      ),
      unityCatalogInfo: pulumi.decodeOptionalObjectInput(
        map['unityCatalogInfo'],
        IcebergCatalogFederatedCatalogOptionsUnityCatalogInfo.fromMap,
      ),
    );
  }
}
