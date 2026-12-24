// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unit_kind_output_variable_mapping_from.dart';
import 'unit_kind_output_variable_mapping_to.dart';

class const UnitKindOutputVariableMapping({
  /// Output variables whose values will be passed on to dependencies
  /// Structure is documented below.
  final pulumi.Input<UnitKindOutputVariableMappingFrom?>? from,

  /// Input variables whose values will be passed on to dependencies
  /// Structure is documented below.
  final pulumi.Input<UnitKindOutputVariableMappingTo?>? to,

  /// name of the variable
  required final pulumi.Input<String> variable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'from':
          ?pulumi.Input.mapOptionalInputValue<
            UnitKindOutputVariableMappingFrom,
            Map<String, dynamic>
          >(from, (value) => value.toMap()),
      'to':
          ?pulumi.Input.mapOptionalInputValue<
            UnitKindOutputVariableMappingTo,
            Map<String, dynamic>
          >(to, (value) => value.toMap()),
      'variable': variable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeOptionalObjectInput(
        map['from'],
        UnitKindOutputVariableMappingFrom.fromMap,
      ),
      to: pulumi.decodeOptionalObjectInput(
        map['to'],
        UnitKindOutputVariableMappingTo.fromMap,
      ),
      variable: pulumi.decodeInput(map['variable'], pulumi.decodeString),
    );
  }
}
