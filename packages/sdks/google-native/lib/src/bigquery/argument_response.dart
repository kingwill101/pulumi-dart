// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_sql_data_type_response.dart';

/// Input/output argument of a function or a stored procedure.
class const ArgumentResponse({
  /// Optional. Defaults to FIXED_TYPE.
  required final pulumi.Input<String> argumentKind,

  /// Required unless argument_kind = ANY_TYPE.
  required final pulumi.Input<StandardSqlDataTypeResponse> dataType,

  /// Optional. Whether the argument is an aggregate function parameter. Must be Unset for routine types other than AGGREGATE_FUNCTION. For AGGREGATE_FUNCTION, if set to false, it is equivalent to adding "NOT AGGREGATE" clause in DDL; Otherwise, it is equivalent to omitting "NOT AGGREGATE" clause in DDL.
  required final pulumi.Input<bool> isAggregate,

  /// Optional. Specifies whether the argument is input or output. Can be set for procedures only.
  required final pulumi.Input<String> mode,

  /// Optional. The name of this argument. Can be absent for function return argument.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'argumentKind': argumentKind,
      'dataType':
          pulumi.Input.mapInputValue<
            StandardSqlDataTypeResponse,
            Map<String, dynamic>
          >(dataType, (value) => value.toMap()),
      'isAggregate': isAggregate,
      'mode': mode,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      argumentKind: pulumi.decodeInput(
        map['argumentKind'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeObjectInput(
        map['dataType'],
        StandardSqlDataTypeResponse.fromMap,
      ),
      isAggregate: pulumi.decodeInput(map['isAggregate'], pulumi.decodeBool),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
