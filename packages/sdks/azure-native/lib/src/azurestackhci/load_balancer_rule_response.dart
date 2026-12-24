// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_rule_properties_response.dart';

/// LoadBalancer Rules
class const LoadBalancerRuleResponse({
  /// name of the load balancer rule
  required final pulumi.Input<String> name,

  /// load balancer rule properties
  required final pulumi.Input<LoadBalancerRulePropertiesResponse> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            LoadBalancerRulePropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        LoadBalancerRulePropertiesResponse.fromMap,
      ),
    );
  }
}
