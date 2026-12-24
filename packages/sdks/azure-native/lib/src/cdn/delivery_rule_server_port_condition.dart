// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_port_match_condition_parameters.dart';

/// Defines the ServerPort condition for the delivery rule.
class const DeliveryRuleServerPortCondition({
  /// Request variable to compare with.
  /// Expected value is 'ServerPort'.
  required final pulumi.Input<String> name,

  /// Defines the parameters for the condition.
  required final pulumi.Input<ServerPortMatchConditionParameters> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            ServerPortMatchConditionParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        ServerPortMatchConditionParameters.fromMap,
      ),
    );
  }
}
