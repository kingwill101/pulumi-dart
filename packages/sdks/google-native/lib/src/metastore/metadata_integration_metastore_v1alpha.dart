// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_catalog_config_metastore_v1alpha.dart';
import 'dataplex_config.dart';

/// Specifies how metastore metadata should be integrated with external services.
class const MetadataIntegrationMetastoreV1alpha({
  /// Optional. The integration config for the Data Catalog service.
  final pulumi.Input<DataCatalogConfigMetastoreV1alpha?>? dataCatalogConfig,

  /// The integration config for the Dataplex service.
  final pulumi.Input<DataplexConfig?>? dataplexConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCatalogConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataCatalogConfigMetastoreV1alpha,
            Map<String, dynamic>
          >(dataCatalogConfig, (value) => value.toMap()),
      'dataplexConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataplexConfig,
            Map<String, dynamic>
          >(dataplexConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCatalogConfig: pulumi.decodeOptionalObjectInput(
        map['dataCatalogConfig'],
        DataCatalogConfigMetastoreV1alpha.fromMap,
      ),
      dataplexConfig: pulumi.decodeOptionalObjectInput(
        map['dataplexConfig'],
        DataplexConfig.fromMap,
      ),
    );
  }
}
