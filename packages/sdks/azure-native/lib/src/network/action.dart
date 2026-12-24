// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter.dart';

/// Action to be taken on a route matching a RouteMap criterion.
class const Action({
  /// List of parameters relevant to the action.For instance if type is drop then parameters has list of prefixes to be dropped.If type is add, parameters would have list of ASN numbers to be added
  final pulumi.Input<List<Parameter>?>? parameters,

  /// Type of action to be taken. Supported types are 'Remove', 'Add', 'Replace', and 'Drop.'
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<Parameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) => pulumi.Input.encodeList<Parameter, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(value, Parameter.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
