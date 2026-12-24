// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogTableStorageDescriptorSkewedInfo({
  /// List of names of columns that contain skewed values.
  final pulumi.Input<List<String>?>? skewedColumnNames,

  /// List of values that appear so frequently as to be considered skewed.
  final pulumi.Input<Map<String, String>?>? skewedColumnValueLocationMaps,

  /// Map of skewed values to the columns that contain them.
  final pulumi.Input<List<String>?>? skewedColumnValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'skewedColumnNames': ?skewedColumnNames,
      'skewedColumnValueLocationMaps': ?skewedColumnValueLocationMaps,
      'skewedColumnValues': ?skewedColumnValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skewedColumnNames: pulumi.decodeOptionalInput(
        map['skewedColumnNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      skewedColumnValueLocationMaps: pulumi.decodeOptionalInput(
        map['skewedColumnValueLocationMaps'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      skewedColumnValues: pulumi.decodeOptionalInput(
        map['skewedColumnValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
