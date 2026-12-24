// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_policy_response.dart';

/// Defines policies applying to an RPC method.
class const MethodPolicyResponse({
  /// Policies that are applicable to the request message.
  required final pulumi.Input<List<FieldPolicyResponse>> requestPolicies,

  /// Selects a method to which these policies should be enforced, for example, "google.pubsub.v1.Subscriber.CreateSubscription". Refer to selector for syntax details. NOTE: This field must not be set in the proto annotation. It will be automatically filled by the service config compiler .
  required final pulumi.Input<String> selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestPolicies':
          pulumi.Input.mapInputValue<
            List<FieldPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            requestPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  FieldPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selector': selector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestPolicies: pulumi.decodeInput(
        map['requestPolicies'],
        (value) => pulumi.decodeObjectList(value, FieldPolicyResponse.fromMap),
      ),
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeString),
    );
  }
}
