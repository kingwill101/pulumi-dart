// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cookies_match_condition_parameters_response.dart';

/// Defines the Cookies condition for the delivery rule.
class const DeliveryRuleCookiesConditionResponse({
  /// Request variable to compare with.
  /// Expected value is 'Cookies'.
  required final pulumi.Input<String> name,

  /// Defines the parameters for the condition.
  required final pulumi.Input<CookiesMatchConditionParametersResponse>
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            CookiesMatchConditionParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        CookiesMatchConditionParametersResponse.fromMap,
      ),
    );
  }
}
