// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_rule_properties.dart';

/// LoadBalancer Rules
class const LoadBalancerRule({
  /// name of the load balancer rule
  required final pulumi.Input<String> name,

  /// load balancer rule properties
  required final pulumi.Input<LoadBalancerRuleProperties> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            LoadBalancerRuleProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        LoadBalancerRuleProperties.fromMap,
      ),
    );
  }
}
