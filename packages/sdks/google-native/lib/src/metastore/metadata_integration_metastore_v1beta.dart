// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_catalog_config_metastore_v1beta.dart';
import 'dataplex_config_metastore_v1beta.dart';

/// Specifies how metastore metadata should be integrated with external services.
class const MetadataIntegrationMetastoreV1beta({
  /// Optional. The integration config for the Data Catalog service.
  final pulumi.Input<DataCatalogConfigMetastoreV1beta?>? dataCatalogConfig,

  /// The integration config for the Dataplex service.
  final pulumi.Input<DataplexConfigMetastoreV1beta?>? dataplexConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCatalogConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataCatalogConfigMetastoreV1beta,
            Map<String, dynamic>
          >(dataCatalogConfig, (value) => value.toMap()),
      'dataplexConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataplexConfigMetastoreV1beta,
            Map<String, dynamic>
          >(dataplexConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCatalogConfig: pulumi.decodeOptionalObjectInput(
        map['dataCatalogConfig'],
        DataCatalogConfigMetastoreV1beta.fromMap,
      ),
      dataplexConfig: pulumi.decodeOptionalObjectInput(
        map['dataplexConfig'],
        DataplexConfigMetastoreV1beta.fromMap,
      ),
    );
  }
}
