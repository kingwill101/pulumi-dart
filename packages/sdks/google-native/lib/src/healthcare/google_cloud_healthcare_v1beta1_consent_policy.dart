// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attribute_healthcare_v1beta1.dart';
import 'expr_healthcare_v1beta1.dart';

/// Represents a user's consent in terms of the resources that can be accessed and under what conditions.
class const GoogleCloudHealthcareV1beta1ConsentPolicy({
  /// The request conditions to meet to grant access. In addition to any supported comparison operators, authorization rules may have `IN` operator as well as at most 10 logical operators that are limited to `AND` (`&&`), `OR` (`||`).
  required final pulumi.Input<ExprHealthcareV1beta1> authorizationRule,

  /// The resources that this policy applies to. A resource is a match if it matches all the attributes listed here. If empty, this policy applies to all User data mappings for the given user.
  final pulumi.Input<List<AttributeHealthcareV1beta1>?>? resourceAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationRule':
          pulumi.Input.mapInputValue<
            ExprHealthcareV1beta1,
            Map<String, dynamic>
          >(authorizationRule, (value) => value.toMap()),
      'resourceAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AttributeHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            resourceAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  AttributeHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationRule: pulumi.decodeObjectInput(
        map['authorizationRule'],
        ExprHealthcareV1beta1.fromMap,
      ),
      resourceAttributes: pulumi.decodeOptionalInput(
        map['resourceAttributes'],
        (value) =>
            pulumi.decodeObjectList(value, AttributeHealthcareV1beta1.fromMap),
      ),
    );
  }
}
