// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routine_argument_table_type_column.dart';

class const RoutineArgumentTableType({
  /// The columns in the table type.
  /// Structure is documented below.
  final pulumi.Input<List<RoutineArgumentTableTypeColumn>?>? columns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoutineArgumentTableTypeColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  RoutineArgumentTableTypeColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          RoutineArgumentTableTypeColumn.fromMap,
        ),
      ),
    );
  }
}
