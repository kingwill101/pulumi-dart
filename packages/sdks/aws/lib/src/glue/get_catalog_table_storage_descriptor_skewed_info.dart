// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCatalogTableStorageDescriptorSkewedInfo({
  /// List of names of columns that contain skewed values.
  required final pulumi.Input<List<String>> skewedColumnNames,

  /// List of values that appear so frequently as to be considered skewed.
  required final pulumi.Input<Map<String, String>>
  skewedColumnValueLocationMaps,

  /// Map of skewed values to the columns that contain them.
  required final pulumi.Input<List<String>> skewedColumnValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'skewedColumnNames': skewedColumnNames,
      'skewedColumnValueLocationMaps': skewedColumnValueLocationMaps,
      'skewedColumnValues': skewedColumnValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skewedColumnNames: pulumi.decodeInput(
        map['skewedColumnNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      skewedColumnValueLocationMaps: pulumi.decodeInput(
        map['skewedColumnValueLocationMaps'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      skewedColumnValues: pulumi.decodeInput(
        map['skewedColumnValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
