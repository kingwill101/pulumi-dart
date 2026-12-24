// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_catalog_catalog_property_data_lake_access_property.dart';
import 'get_catalog_catalog_property_iceberg_optimization_property.dart';

class const GetCatalogCatalogProperty({
  /// Map of custom key-value pairs for the catalog properties.
  required final pulumi.Input<Map<String, String>> customProperties,

  /// Data lake access properties. See `dataLakeAccessProperties` Block below.
  required final pulumi.Input<
    List<GetCatalogCatalogPropertyDataLakeAccessProperty>
  >
  dataLakeAccessProperties,

  /// Iceberg optimization properties. See `icebergOptimizationProperties` Block below.
  required final pulumi.Input<
    List<GetCatalogCatalogPropertyIcebergOptimizationProperty>
  >
  icebergOptimizationProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': customProperties,
      'dataLakeAccessProperties':
          pulumi.Input.mapInputValue<
            List<GetCatalogCatalogPropertyDataLakeAccessProperty>,
            List<Map<String, dynamic>>
          >(
            dataLakeAccessProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetCatalogCatalogPropertyDataLakeAccessProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'icebergOptimizationProperties':
          pulumi.Input.mapInputValue<
            List<GetCatalogCatalogPropertyIcebergOptimizationProperty>,
            List<Map<String, dynamic>>
          >(
            icebergOptimizationProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetCatalogCatalogPropertyIcebergOptimizationProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeInput(
        map['customProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      dataLakeAccessProperties: pulumi.decodeInput(
        map['dataLakeAccessProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogCatalogPropertyDataLakeAccessProperty.fromMap,
        ),
      ),
      icebergOptimizationProperties: pulumi.decodeInput(
        map['icebergOptimizationProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCatalogCatalogPropertyIcebergOptimizationProperty.fromMap,
        ),
      ),
    );
  }
}
