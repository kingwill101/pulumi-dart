// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'socket_addr_match_condition_parameters_response.dart';

/// Defines the SocketAddress condition for the delivery rule.
class const DeliveryRuleSocketAddrConditionResponse({
  /// Request variable to compare with.
  /// Expected value is 'SocketAddr'.
  required final pulumi.Input<String> name,

  /// Defines the parameters for the condition.
  required final pulumi.Input<SocketAddrMatchConditionParametersResponse>
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            SocketAddrMatchConditionParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        SocketAddrMatchConditionParametersResponse.fromMap,
      ),
    );
  }
}
