// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_cells_filter_table_data.dart';
import 'data_cells_filter_timeouts.dart';

/// Input properties used for looking up and filtering DataCellsFilter resources.
class const DataCellsFilterState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Information about the data cells filter. See Table Data below for details.
  final pulumi.Input<DataCellsFilterTableData?>? tableData,
  final pulumi.Input<DataCellsFilterTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'tableData':
          ?pulumi.Input.mapOptionalInputValue<
            DataCellsFilterTableData,
            Map<String, dynamic>
          >(tableData, (value) => value.toMap()),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DataCellsFilterTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableData: pulumi.decodeOptionalObjectInput(
        map['tableData'],
        DataCellsFilterTableData.fromMap,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DataCellsFilterTimeouts.fromMap,
      ),
    );
  }
}
