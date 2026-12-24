// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routine_argument_table_type.dart';

class const RoutineArgument({
  /// Defaults to FIXED_TYPE.
  /// Default value is `FIXED_TYPE`.
  /// Possible values are: `FIXED_TYPE`, `ANY_TYPE`, `FIXED_TABLE`, `ANY_TABLE`.
  final pulumi.Input<String?>? argumentKind,

  /// A JSON schema for the data type. Required if argumentKind = FIXED_TYPE.
  /// ~&gt;**NOTE**: Because this field expects a JSON string, any changes to the string
  /// will create a diff, even if the JSON itself hasn't changed. If the API returns
  /// a different value for the same schema, e.g. it switched the order of values
  /// or replaced STRUCT field type with RECORD field type, we currently cannot
  /// suppress the recurring diff this causes. As a workaround, we recommend using
  /// the schema as returned by the API.
  final pulumi.Input<String?>? dataType,

  /// Specifies whether the argument is input or output. Can be set for procedures only.
  /// Possible values are: `IN`, `OUT`, `INOUT`.
  final pulumi.Input<String?>? mode,

  /// The name of this argument. Can be absent for function return argument.
  final pulumi.Input<String?>? name,

  /// If argumentKind is FIXED_TABLE, a schema for the table type.
  /// Structure is documented below.
  final pulumi.Input<RoutineArgumentTableType?>? tableType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'argumentKind': ?argumentKind,
      'dataType': ?dataType,
      'mode': ?mode,
      'name': ?name,
      'tableType':
          ?pulumi.Input.mapOptionalInputValue<
            RoutineArgumentTableType,
            Map<String, dynamic>
          >(tableType, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      argumentKind: pulumi.decodeOptionalInput(
        map['argumentKind'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tableType: pulumi.decodeOptionalObjectInput(
        map['tableType'],
        RoutineArgumentTableType.fromMap,
      ),
    );
  }
}
