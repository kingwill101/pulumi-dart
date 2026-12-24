// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remote_address_match_condition_parameters_response.dart';

/// Defines the RemoteAddress condition for the delivery rule.
class const DeliveryRuleRemoteAddressConditionResponse({
  /// Request variable to compare with.
  /// Expected value is 'RemoteAddress'.
  required final pulumi.Input<String> name,

  /// Defines the parameters for the condition.
  required final pulumi.Input<RemoteAddressMatchConditionParametersResponse>
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            RemoteAddressMatchConditionParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        RemoteAddressMatchConditionParametersResponse.fromMap,
      ),
    );
  }
}
