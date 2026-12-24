// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_boundary_policy_rule_access_boundary_rule_availability_condition.dart';

class const AccessBoundaryPolicyRuleAccessBoundaryRule({
  /// The availability condition further constrains the access allowed by the access boundary rule.
  /// Structure is documented below.
  final pulumi.Input<
    AccessBoundaryPolicyRuleAccessBoundaryRuleAvailabilityCondition?
  >?
  availabilityCondition,

  /// A list of permissions that may be allowed for use on the specified resource.
  final pulumi.Input<List<String>?>? availablePermissions,

  /// The full resource name of a Google Cloud resource entity.
  final pulumi.Input<String?>? availableResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityCondition':
          ?pulumi.Input.mapOptionalInputValue<
            AccessBoundaryPolicyRuleAccessBoundaryRuleAvailabilityCondition,
            Map<String, dynamic>
          >(availabilityCondition, (value) => value.toMap()),
      'availablePermissions': ?availablePermissions,
      'availableResource': ?availableResource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityCondition: pulumi.decodeOptionalObjectInput(
        map['availabilityCondition'],
        AccessBoundaryPolicyRuleAccessBoundaryRuleAvailabilityCondition.fromMap,
      ),
      availablePermissions: pulumi.decodeOptionalInput(
        map['availablePermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availableResource: pulumi.decodeOptionalInput(
        map['availableResource'],
        pulumi.decodeString,
      ),
    );
  }
}
