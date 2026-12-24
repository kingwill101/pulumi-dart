// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_rule_action_invoke_api.dart';

class const RoutingRuleAction({
  /// Configuration to invoke a stage of a target API. Only REST APIs are supported. See below.
  required final pulumi.Input<RoutingRuleActionInvokeApi> invokeApi,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'invokeApi':
          pulumi.Input.mapInputValue<
            RoutingRuleActionInvokeApi,
            Map<String, dynamic>
          >(invokeApi, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      invokeApi: pulumi.decodeObjectInput(
        map['invokeApi'],
        RoutingRuleActionInvokeApi.fromMap,
      ),
    );
  }
}
