// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goldengate_connection_properties_iceberg_connection_properties_catalog.dart';
import 'goldengate_connection_properties_iceberg_connection_properties_storage.dart';

class const GoldengateConnectionPropertiesIcebergConnectionProperties({
  /// The Iceberg catalog details.
  /// Structure is documented below.
  required final pulumi.Input<
    GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalog
  >
  catalog,

  /// The Iceberg storage details.
  /// Structure is documented below.
  required final pulumi.Input<
    GoldengateConnectionPropertiesIcebergConnectionPropertiesStorage
  >
  storage,

  /// The technology type of Iceberg connection.
  required final pulumi.Input<String> technologyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalog':
          pulumi.Input.mapInputValue<
            GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalog,
            Map<String, dynamic>
          >(catalog, (value) => value.toMap()),
      'storage':
          pulumi.Input.mapInputValue<
            GoldengateConnectionPropertiesIcebergConnectionPropertiesStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'technologyType': technologyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalog: pulumi.decodeObjectInput(
        map['catalog'],
        GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalog
            .fromMap,
      ),
      storage: pulumi.decodeObjectInput(
        map['storage'],
        GoldengateConnectionPropertiesIcebergConnectionPropertiesStorage
            .fromMap,
      ),
      technologyType: pulumi.decodeInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
    );
  }
}
