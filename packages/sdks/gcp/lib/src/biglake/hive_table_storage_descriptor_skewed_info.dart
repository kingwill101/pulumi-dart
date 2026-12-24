// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hive_table_storage_descriptor_skewed_info_skewed_col_value.dart';
import 'hive_table_storage_descriptor_skewed_info_skewed_key_values_location.dart';

class const HiveTableStorageDescriptorSkewedInfo({
  /// The column names that are skewed.
  required final pulumi.Input<List<String>> skewedColNames,

  /// The skewed column values.
  /// Structure is documented below.
  required final pulumi.Input<
    List<HiveTableStorageDescriptorSkewedInfoSkewedColValue>
  >
  skewedColValues,

  /// The skewed key values locations.
  /// Structure is documented below.
  required final pulumi.Input<
    List<HiveTableStorageDescriptorSkewedInfoSkewedKeyValuesLocation>
  >
  skewedKeyValuesLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'skewedColNames': skewedColNames,
      'skewedColValues':
          pulumi.Input.mapInputValue<
            List<HiveTableStorageDescriptorSkewedInfoSkewedColValue>,
            List<Map<String, dynamic>>
          >(
            skewedColValues,
            (value) =>
                pulumi.Input.encodeList<
                  HiveTableStorageDescriptorSkewedInfoSkewedColValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'skewedKeyValuesLocations':
          pulumi.Input.mapInputValue<
            List<HiveTableStorageDescriptorSkewedInfoSkewedKeyValuesLocation>,
            List<Map<String, dynamic>>
          >(
            skewedKeyValuesLocations,
            (value) =>
                pulumi.Input.encodeList<
                  HiveTableStorageDescriptorSkewedInfoSkewedKeyValuesLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skewedColNames: pulumi.decodeInput(
        map['skewedColNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      skewedColValues: pulumi.decodeInput(
        map['skewedColValues'],
        (value) => pulumi.decodeObjectList(
          value,
          HiveTableStorageDescriptorSkewedInfoSkewedColValue.fromMap,
        ),
      ),
      skewedKeyValuesLocations: pulumi.decodeInput(
        map['skewedKeyValuesLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          HiveTableStorageDescriptorSkewedInfoSkewedKeyValuesLocation.fromMap,
        ),
      ),
    );
  }
}
