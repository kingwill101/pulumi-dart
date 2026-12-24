// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_expiration_action_parameters_response.dart';

/// Defines the cache expiration action for the delivery rule.
class const DeliveryRuleCacheExpirationActionResponse({
  /// The name of the action for the delivery rule.
  /// Expected value is 'CacheExpiration'.
  required final pulumi.Input<String> name,

  /// Defines the parameters for the action.
  required final pulumi.Input<CacheExpirationActionParametersResponse>
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            CacheExpirationActionParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        CacheExpirationActionParametersResponse.fromMap,
      ),
    );
  }
}
