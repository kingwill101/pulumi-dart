// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'argument_argument_kind.dart';
import 'argument_mode.dart';
import 'standard_sql_data_type.dart';

/// Input/output argument of a function or a stored procedure.
class const Argument({
  /// Optional. Defaults to FIXED_TYPE.
  final pulumi.Input<ArgumentArgumentKind?>? argumentKind,

  /// Required unless argument_kind = ANY_TYPE.
  final pulumi.Input<StandardSqlDataType?>? dataType,

  /// Optional. Whether the argument is an aggregate function parameter. Must be Unset for routine types other than AGGREGATE_FUNCTION. For AGGREGATE_FUNCTION, if set to false, it is equivalent to adding "NOT AGGREGATE" clause in DDL; Otherwise, it is equivalent to omitting "NOT AGGREGATE" clause in DDL.
  final pulumi.Input<bool?>? isAggregate,

  /// Optional. Specifies whether the argument is input or output. Can be set for procedures only.
  final pulumi.Input<ArgumentMode?>? mode,

  /// Optional. The name of this argument. Can be absent for function return argument.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'argumentKind':
          ?pulumi.Input.mapOptionalInputValue<ArgumentArgumentKind, String>(
            argumentKind,
            (value) => value.wireValue,
          ),
      'dataType':
          ?pulumi.Input.mapOptionalInputValue<
            StandardSqlDataType,
            Map<String, dynamic>
          >(dataType, (value) => value.toMap()),
      'isAggregate': ?isAggregate,
      'mode': ?pulumi.Input.mapOptionalInputValue<ArgumentMode, String>(
        mode,
        (value) => value.wireValue,
      ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      argumentKind: pulumi.decodeEnumOptionalInput(
        map['argumentKind'],
        ArgumentArgumentKind.fromValue,
      ),
      dataType: pulumi.decodeOptionalObjectInput(
        map['dataType'],
        StandardSqlDataType.fromMap,
      ),
      isAggregate: pulumi.decodeOptionalInput(
        map['isAggregate'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeEnumOptionalInput(map['mode'], ArgumentMode.fromValue),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
