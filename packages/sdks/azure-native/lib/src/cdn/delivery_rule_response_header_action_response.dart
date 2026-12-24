// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header_action_parameters_response.dart';

/// Defines the response header action for the delivery rule.
class const DeliveryRuleResponseHeaderActionResponse({
  /// The name of the action for the delivery rule.
  /// Expected value is 'ModifyResponseHeader'.
  required final pulumi.Input<String> name,

  /// Defines the parameters for the action.
  required final pulumi.Input<HeaderActionParametersResponse> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            HeaderActionParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        HeaderActionParametersResponse.fromMap,
      ),
    );
  }
}
