// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'socket_addr_match_condition_parameters.dart';

/// Defines the SocketAddress condition for the delivery rule.
class const DeliveryRuleSocketAddrCondition({
  /// Request variable to compare with.
  /// Expected value is 'SocketAddr'.
  required final pulumi.Input<String> name,

  /// Defines the parameters for the condition.
  required final pulumi.Input<SocketAddrMatchConditionParameters> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            SocketAddrMatchConditionParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        SocketAddrMatchConditionParameters.fromMap,
      ),
    );
  }
}
