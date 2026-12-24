// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metastore_service_metadata_integration_data_catalog_config.dart';

class const MetastoreServiceMetadataIntegration({
  /// The integration config for the Data Catalog service.
  /// Structure is documented below.
  required final pulumi.Input<
    MetastoreServiceMetadataIntegrationDataCatalogConfig
  >
  dataCatalogConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCatalogConfig':
          pulumi.Input.mapInputValue<
            MetastoreServiceMetadataIntegrationDataCatalogConfig,
            Map<String, dynamic>
          >(dataCatalogConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCatalogConfig: pulumi.decodeObjectInput(
        map['dataCatalogConfig'],
        MetastoreServiceMetadataIntegrationDataCatalogConfig.fromMap,
      ),
    );
  }
}
