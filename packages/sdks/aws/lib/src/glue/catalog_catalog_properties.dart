// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_catalog_properties_data_lake_access_properties.dart';
import 'catalog_catalog_properties_iceberg_optimization_properties.dart';

class const CatalogCatalogProperties({
  /// Map of custom key-value pairs for the catalog properties.
  final pulumi.Input<Map<String, String>?>? customProperties,

  /// Configuration block for data lake access properties. See `dataLakeAccessProperties` Block below.
  final pulumi.Input<CatalogCatalogPropertiesDataLakeAccessProperties?>?
  dataLakeAccessProperties,

  /// Configuration block for Iceberg optimization properties. See `icebergOptimizationProperties` Block below.
  final pulumi.Input<CatalogCatalogPropertiesIcebergOptimizationProperties?>?
  icebergOptimizationProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': ?customProperties,
      'dataLakeAccessProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogCatalogPropertiesDataLakeAccessProperties,
            Map<String, dynamic>
          >(dataLakeAccessProperties, (value) => value.toMap()),
      'icebergOptimizationProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogCatalogPropertiesIcebergOptimizationProperties,
            Map<String, dynamic>
          >(icebergOptimizationProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      dataLakeAccessProperties: pulumi.decodeOptionalObjectInput(
        map['dataLakeAccessProperties'],
        CatalogCatalogPropertiesDataLakeAccessProperties.fromMap,
      ),
      icebergOptimizationProperties: pulumi.decodeOptionalObjectInput(
        map['icebergOptimizationProperties'],
        CatalogCatalogPropertiesIcebergOptimizationProperties.fromMap,
      ),
    );
  }
}
