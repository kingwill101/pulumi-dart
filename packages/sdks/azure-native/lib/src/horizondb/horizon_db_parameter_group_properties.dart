// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_properties.dart';

/// Properties of a HorizonDB parameter group.
class const HorizonDbParameterGroupProperties({
  /// Indicates whether the parameters should be applied immediately.
  final pulumi.Input<bool?>? applyImmediately,

  /// Description of the parameter group.
  final pulumi.Input<String?>? description,

  /// Parameters in the parameter group.
  final pulumi.Input<List<ParameterProperties>?>? parameters,

  /// PostgreSQL version for the parameter group.
  final pulumi.Input<int?>? pgVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyImmediately': ?applyImmediately,
      'description': ?description,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParameterProperties>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pgVersion': ?pgVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(value, ParameterProperties.fromMap),
      ),
      pgVersion: pulumi.decodeOptionalInput(map['pgVersion'], pulumi.decodeInt),
    );
  }
}
