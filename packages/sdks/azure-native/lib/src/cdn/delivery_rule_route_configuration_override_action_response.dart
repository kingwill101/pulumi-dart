// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_configuration_override_action_parameters_response.dart';

/// Defines the route configuration override action for the delivery rule. Only applicable to Frontdoor Standard/Premium Profiles.
class const DeliveryRuleRouteConfigurationOverrideActionResponse({
  /// The name of the action for the delivery rule.
  /// Expected value is 'RouteConfigurationOverride'.
  required final pulumi.Input<String> name,

  /// Defines the parameters for the action.
  required final pulumi.Input<
    RouteConfigurationOverrideActionParametersResponse
  >
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            RouteConfigurationOverrideActionParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        RouteConfigurationOverrideActionParametersResponse.fromMap,
      ),
    );
  }
}
