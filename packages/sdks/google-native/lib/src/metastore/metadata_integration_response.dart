// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_catalog_config_response.dart';

/// Specifies how metastore metadata should be integrated with external services.
class const MetadataIntegrationResponse({
  /// Optional. The integration config for the Data Catalog service.
  required final pulumi.Input<DataCatalogConfigResponse> dataCatalogConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCatalogConfig':
          pulumi.Input.mapInputValue<
            DataCatalogConfigResponse,
            Map<String, dynamic>
          >(dataCatalogConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCatalogConfig: pulumi.decodeObjectInput(
        map['dataCatalogConfig'],
        DataCatalogConfigResponse.fromMap,
      ),
    );
  }
}
