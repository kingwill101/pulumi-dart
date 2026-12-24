// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bigtable_column_family_response.dart';

class const BigtableOptionsResponse({
  /// [Optional] List of column families to expose in the table schema along with their types. This list restricts the column families that can be referenced in queries and specifies their value types. You can use this list to do type conversions - see the 'type' field for more details. If you leave this list empty, all column families are present in the table schema and their values are read as BYTES. During a query only the column families referenced in that query are read from Bigtable.
  required final pulumi.Input<List<BigtableColumnFamilyResponse>>
  columnFamilies,

  /// [Optional] If field is true, then the column families that are not specified in columnFamilies list are not exposed in the table schema. Otherwise, they are read with BYTES type values. The default value is false.
  required final pulumi.Input<bool> ignoreUnspecifiedColumnFamilies,

  /// [Optional] If field is true, then the rowkey column families will be read and converted to string. Otherwise they are read with BYTES type values and users need to manually cast them with CAST if necessary. The default value is false.
  required final pulumi.Input<bool> readRowkeyAsString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnFamilies':
          pulumi.Input.mapInputValue<
            List<BigtableColumnFamilyResponse>,
            List<Map<String, dynamic>>
          >(
            columnFamilies,
            (value) =>
                pulumi.Input.encodeList<
                  BigtableColumnFamilyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ignoreUnspecifiedColumnFamilies': ignoreUnspecifiedColumnFamilies,
      'readRowkeyAsString': readRowkeyAsString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnFamilies: pulumi.decodeInput(
        map['columnFamilies'],
        (value) => pulumi.decodeObjectList(
          value,
          BigtableColumnFamilyResponse.fromMap,
        ),
      ),
      ignoreUnspecifiedColumnFamilies: pulumi.decodeInput(
        map['ignoreUnspecifiedColumnFamilies'],
        pulumi.decodeBool,
      ),
      readRowkeyAsString: pulumi.decodeInput(
        map['readRowkeyAsString'],
        pulumi.decodeBool,
      ),
    );
  }
}
