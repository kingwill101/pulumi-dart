// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_catalog_config_response_metastore_v1beta.dart';
import 'dataplex_config_response_metastore_v1beta.dart';

/// Specifies how metastore metadata should be integrated with external services.
class const MetadataIntegrationResponseMetastoreV1beta({
  /// Optional. The integration config for the Data Catalog service.
  required final pulumi.Input<DataCatalogConfigResponseMetastoreV1beta>
  dataCatalogConfig,

  /// The integration config for the Dataplex service.
  required final pulumi.Input<DataplexConfigResponseMetastoreV1beta>
  dataplexConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCatalogConfig':
          pulumi.Input.mapInputValue<
            DataCatalogConfigResponseMetastoreV1beta,
            Map<String, dynamic>
          >(dataCatalogConfig, (value) => value.toMap()),
      'dataplexConfig':
          pulumi.Input.mapInputValue<
            DataplexConfigResponseMetastoreV1beta,
            Map<String, dynamic>
          >(dataplexConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCatalogConfig: pulumi.decodeObjectInput(
        map['dataCatalogConfig'],
        DataCatalogConfigResponseMetastoreV1beta.fromMap,
      ),
      dataplexConfig: pulumi.decodeObjectInput(
        map['dataplexConfig'],
        DataplexConfigResponseMetastoreV1beta.fromMap,
      ),
    );
  }
}
