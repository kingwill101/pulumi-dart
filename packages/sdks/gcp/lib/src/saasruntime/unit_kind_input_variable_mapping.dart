// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unit_kind_input_variable_mapping_from.dart';
import 'unit_kind_input_variable_mapping_to.dart';

class const UnitKindInputVariableMapping({
  /// Output variables whose values will be passed on to dependencies
  /// Structure is documented below.
  final pulumi.Input<UnitKindInputVariableMappingFrom?>? from,

  /// Input variables whose values will be passed on to dependencies
  /// Structure is documented below.
  final pulumi.Input<UnitKindInputVariableMappingTo?>? to,

  /// name of the variable
  required final pulumi.Input<String> variable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'from':
          ?pulumi.Input.mapOptionalInputValue<
            UnitKindInputVariableMappingFrom,
            Map<String, dynamic>
          >(from, (value) => value.toMap()),
      'to':
          ?pulumi.Input.mapOptionalInputValue<
            UnitKindInputVariableMappingTo,
            Map<String, dynamic>
          >(to, (value) => value.toMap()),
      'variable': variable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeOptionalObjectInput(
        map['from'],
        UnitKindInputVariableMappingFrom.fromMap,
      ),
      to: pulumi.decodeOptionalObjectInput(
        map['to'],
        UnitKindInputVariableMappingTo.fromMap,
      ),
      variable: pulumi.decodeInput(map['variable'], pulumi.decodeString),
    );
  }
}
