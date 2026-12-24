// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_rule_response.dart';

/// A policy that specifies the delivery rules to be used for an endpoint.
class const EndpointPropertiesUpdateParametersDeliveryPolicyResponse({
  /// User-friendly description of the policy.
  final pulumi.Input<String?>? description,

  /// A list of the delivery rules.
  required final pulumi.Input<List<DeliveryRuleResponse>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'rules':
          pulumi.Input.mapInputValue<
            List<DeliveryRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  DeliveryRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, DeliveryRuleResponse.fromMap),
      ),
    );
  }
}
