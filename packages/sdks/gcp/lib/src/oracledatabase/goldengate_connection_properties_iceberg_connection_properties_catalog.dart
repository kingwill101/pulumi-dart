// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goldengate_connection_properties_iceberg_connection_properties_catalog_glue_iceberg_catalog.dart';
import 'goldengate_connection_properties_iceberg_connection_properties_catalog_nessie_iceberg_catalog.dart';
import 'goldengate_connection_properties_iceberg_connection_properties_catalog_polaris_iceberg_catalog.dart';
import 'goldengate_connection_properties_iceberg_connection_properties_catalog_rest_iceberg_catalog.dart';

class const GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalog({
  /// The type of Iceberg catalog.
  /// Possible values:
  /// GLUE
  /// HADOOP
  /// NESSIE
  /// POLARIS
  /// REST
  required final pulumi.Input<String> catalogType,

  /// The Glue Iceberg catalog.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogGlueIcebergCatalog?
  >?
  glueIcebergCatalog,

  /// The Nessie Iceberg catalog.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogNessieIcebergCatalog?
  >?
  nessieIcebergCatalog,

  /// The Polaris Iceberg catalog.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogPolarisIcebergCatalog?
  >?
  polarisIcebergCatalog,

  /// The REST Iceberg catalog.
  /// Structure is documented below.
  final pulumi.Input<
    GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogRestIcebergCatalog?
  >?
  restIcebergCatalog,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogType': catalogType,
      'glueIcebergCatalog':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogGlueIcebergCatalog,
            Map<String, dynamic>
          >(glueIcebergCatalog, (value) => value.toMap()),
      'nessieIcebergCatalog':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogNessieIcebergCatalog,
            Map<String, dynamic>
          >(nessieIcebergCatalog, (value) => value.toMap()),
      'polarisIcebergCatalog':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogPolarisIcebergCatalog,
            Map<String, dynamic>
          >(polarisIcebergCatalog, (value) => value.toMap()),
      'restIcebergCatalog':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogRestIcebergCatalog,
            Map<String, dynamic>
          >(restIcebergCatalog, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogType: pulumi.decodeInput(map['catalogType'], pulumi.decodeString),
      glueIcebergCatalog: pulumi.decodeOptionalObjectInput(
        map['glueIcebergCatalog'],
        GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogGlueIcebergCatalog
            .fromMap,
      ),
      nessieIcebergCatalog: pulumi.decodeOptionalObjectInput(
        map['nessieIcebergCatalog'],
        GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogNessieIcebergCatalog
            .fromMap,
      ),
      polarisIcebergCatalog: pulumi.decodeOptionalObjectInput(
        map['polarisIcebergCatalog'],
        GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogPolarisIcebergCatalog
            .fromMap,
      ),
      restIcebergCatalog: pulumi.decodeOptionalObjectInput(
        map['restIcebergCatalog'],
        GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogRestIcebergCatalog
            .fromMap,
      ),
    );
  }
}
