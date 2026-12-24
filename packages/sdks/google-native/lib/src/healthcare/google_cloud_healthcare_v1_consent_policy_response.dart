// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attribute_response.dart';
import 'expr_response.dart';

/// Represents a user's consent in terms of the resources that can be accessed and under what conditions.
class const GoogleCloudHealthcareV1ConsentPolicyResponse({
  /// The request conditions to meet to grant access. In addition to any supported comparison operators, authorization rules may have `IN` operator as well as at most 10 logical operators that are limited to `AND` (`&&`), `OR` (`||`).
  required final pulumi.Input<ExprResponse> authorizationRule,

  /// The resources that this policy applies to. A resource is a match if it matches all the attributes listed here. If empty, this policy applies to all User data mappings for the given user.
  required final pulumi.Input<List<AttributeResponse>> resourceAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationRule':
          pulumi.Input.mapInputValue<ExprResponse, Map<String, dynamic>>(
            authorizationRule,
            (value) => value.toMap(),
          ),
      'resourceAttributes':
          pulumi.Input.mapInputValue<
            List<AttributeResponse>,
            List<Map<String, dynamic>>
          >(
            resourceAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  AttributeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationRule: pulumi.decodeObjectInput(
        map['authorizationRule'],
        ExprResponse.fromMap,
      ),
      resourceAttributes: pulumi.decodeInput(
        map['resourceAttributes'],
        (value) => pulumi.decodeObjectList(value, AttributeResponse.fromMap),
      ),
    );
  }
}
