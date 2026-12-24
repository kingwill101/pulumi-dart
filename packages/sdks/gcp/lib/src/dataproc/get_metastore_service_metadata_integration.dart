// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_metastore_service_metadata_integration_data_catalog_config.dart';

class const GetMetastoreServiceMetadataIntegration({
  /// The integration config for the Data Catalog service.
  required final pulumi.Input<
    List<GetMetastoreServiceMetadataIntegrationDataCatalogConfig>
  >
  dataCatalogConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCatalogConfigs':
          pulumi.Input.mapInputValue<
            List<GetMetastoreServiceMetadataIntegrationDataCatalogConfig>,
            List<Map<String, dynamic>>
          >(
            dataCatalogConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetMetastoreServiceMetadataIntegrationDataCatalogConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCatalogConfigs: pulumi.decodeInput(
        map['dataCatalogConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceMetadataIntegrationDataCatalogConfig.fromMap,
        ),
      ),
    );
  }
}
